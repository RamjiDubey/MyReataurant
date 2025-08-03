//
//  CartManager.swift
//  MyRestaurant
//
//  Created by RAM JI DUBEY on 01/08/25.
//

final class CartManager {
    static let shared = CartManager()
    private init() {}

    struct CartItem: Hashable {
        let cuisineId: String
        let dish: Dish
        var quantity: Int
    }

    var items: [CartItem] = []

    func add(dish: Dish) {
        if let index = items.firstIndex(where: { $0.dish.id == dish.id }) {
            items[index].quantity += 1
        } else {
            items.append(CartItem(cuisineId: dish.id ?? "", dish: dish, quantity: 1))
        }
    }
    
    func remove(dish: Dish) {
        if let index = items.firstIndex(where: { $0.dish.id == dish.id }) {
            if items[index].quantity > 1 {
                items[index].quantity -= 1
            } else {
                items.remove(at: index)
            }
        }
    }

    func totalAmount() -> Int {
        return items.reduce(0) { $0 + (Int($1.dish.price ?? "") ?? 0) * $1.quantity }
    }

    func taxAmount() -> Double {
        return (Double(totalAmount()) * 0.5)
    }

    func grandTotal() -> Double {
        return Double(totalAmount()) + taxAmount()
    }
}
