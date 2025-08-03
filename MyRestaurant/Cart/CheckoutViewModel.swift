//
//  CheckoutViewModel.swift
//  MyRestaurant
//
//  Created by RAM JI DUBEY on 01/08/25.
//

import UserNotifications

final class CheckoutViewModel {
    var cartItems: [CartManager.CartItem] {
        return CartManager.shared.items
    }
    
    func total() -> Int {
        return CartManager.shared.totalAmount()
    }

    func placeOrder(completion: @escaping (Bool, String?) -> Void) {
        APIService.shared.placeOrder(items: cartItems) { [weak self] success, ref in
            guard let self else { return }
            completion(success, ref)
            let summary = self.orderSummaryBody(from: cartItems)
            self.sendLocalNotification(title: "order_placed_success".translate(),
                                       body: summary)
        }
    }
    
    func sendLocalNotification(title: String, body: String) {
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body
        content.sound = .defaultRingtone

        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 1, repeats: false)
        let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Failed to add notification: \(error.localizedDescription)")
            }
        }
    }
    
    func orderSummaryBody(from items: [CartManager.CartItem]) -> String {
        items
            .filter { $0.quantity > 0 }
            .map { "\($0.quantity) \($0.dish.name)" }
            .joined(separator: ", ")
    }
}
