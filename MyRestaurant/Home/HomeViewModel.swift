//
//  HomeViewModel.swift
//  MyRestaurant
//
//  Created by RAM JI DUBEY on 01/08/25.
//

import UIKit

final class HomeViewModel {
    var added_dishes: [Dish] = []
    var reloadUI: (() -> Void)?

    var cuisines: [Cuisine] = [] {
        didSet {
            self.reloadUI?()
        }
    }
    
    var topDishes: [Dish] {
        return cuisines.flatMap { $0.items }.prefix(3).map { $0 }
    }
    
    init() {
        fetchCuisines()
    }
    
    func fetchCuisines() {
        APIService.shared.fetchCuisines {[weak self] cuisines in
            guard let cuisines else { return }
            self?.cuisines = cuisines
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
        print("Home ViewModel Deinitialized")
    }
}
