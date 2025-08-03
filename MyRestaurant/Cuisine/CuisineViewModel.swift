//
//  CuisineViewModel.swift
//  MyRestaurant
//
//  Created by RAM JI DUBEY on 01/08/25.
//

final class CuisineDetailViewModel {
    let cuisine: Cuisine
    var reloadUI: (() -> Void)?

    init(cuisine: Cuisine) {
        self.cuisine = cuisine
    }

    var items: [Dish] {
        cuisine.items
    }
}
