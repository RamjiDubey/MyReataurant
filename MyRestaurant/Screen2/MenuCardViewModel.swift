//
//  MenuCardViewModel.swift
//  MyRestaurant
//
//  Created by RAM JI DUBEY on 02/08/25.
//

final class MenuCardViewModel {
    
    private let cuisine: Cuisine
    var reloadUI: (() -> Void)?
    var dishes: [FilteredItemListResponse.Dish] = [] {
        didSet {
            self.reloadUI?()
        }
    }
    
    init(cuisine: Cuisine) {
        self.cuisine = cuisine
        fetchFilteredDishes()
    }
    
    func fetchFilteredDishes() {
        APIService.shared.fetchFilteredDishes(cuisineTypes: [cuisine.cuisine_name],
                                              minPrice:  Int(cuisine.items.first?.price ?? "0"),
                                              minRating: Int(cuisine.items.first?.rating ?? "")
        ) {[weak self] response in
            guard let self, let response else { return }
            let allDishes = response.cuisines?.flatMap { $0.items } ?? []
            self.dishes = allDishes
        }
    }
    
    func addDishToCart(_ dish: Dish, quantity: Int) {
        if quantity > 0 {
            CartManager.shared.add(dish: dish)
        } else {
            CartManager.shared.remove(dish: dish)
        }
    }
    
    deinit {
        print("Screen2ViewModel  Deinitialized")
    }
}
