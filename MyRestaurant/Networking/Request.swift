//
//  Request.swift
//  MyRestaurant
//
//  Created by RAM JI DUBEY on 02/08/25.
//

import Foundation

enum Request {
    case cuisines(page: Int, count: Int)
    case dish(itemId: Int)
    case filteredDishes(cuisineTypes: [String]?, minPrice: Int?, maxPrice: Int?, minRating: Int?)
    case placeOrder(items: [CartManager.CartItem])
    
    private var baseURL: String {
        return "https://uat.onebanc.ai/emulator/interview"
    }
    
    var path: String {
        switch self {
        case .cuisines:
            return "/get_item_list"
        case .dish:
            return "/get_item_by_id"
        case .filteredDishes:
            return "/get_item_by_filter"
        case .placeOrder:
            return "/make_payment"
        }
    }

    var proxyAction: String {
        switch self {
        case .cuisines:
            return "get_item_list"
        case .dish:
            return "get_item_by_id"
        case .filteredDishes:
            return "get_item_by_filter"
        case .placeOrder:
            return "make_payment"
        }
    }

    var method: String {
        return "POST"
    }

    var headers: [String: String] {
        return [
            "X-Partner-API-Key": "uonebancservceemultrS3cg8RaL30",
            "Content-Type": "application/json",
            "X-Forward-Proxy-Action": proxyAction
        ]
    }

    var body: [String: Any]? {
        switch self {
        case .cuisines(let page, let count):
            return ["page": page, "count": count]
        case .dish(let itemId):
            return ["item_id": itemId]
        case .filteredDishes(let types, let min, let max, let rating):
            var body: [String: Any] = [:]
            if let types = types, !types.isEmpty {
                body["cuisine_type"] = types
            }
            if let min = min, let max = max {
                body["price_range"] = ["min_amount": min, "max_amount": max]
            }
            if let rating = rating {
                body["min_rating"] = rating
            }
            return body.isEmpty ? nil : body
        case .placeOrder(let items):
            let totalAmount = CartManager.shared.grandTotal()//items.reduce(0) { $0 + (Int($1.dish.price ?? "") ?? 0) * $1.quantity }
            let totalItems = items.reduce(0) { $0 + $1.quantity }
            let dataArray = items.map {
                [
                    "cuisine_id": $0.cuisineId,
                    "item_id": $0.dish.id,
                    "item_price": Int($0.dish.price ?? "") ?? 0,
                    "item_quantity": $0.quantity
                ]
            }
            return [
                "total_amount": "\(totalAmount)",
                "total_items": totalItems,
                "data": dataArray
            ]
        }
    }

    var urlRequest: URLRequest? {
        guard let url = URL(string: baseURL + path) else { return nil }
        var request = URLRequest(url: url)
        request.httpMethod = method
        headers.forEach { request.setValue($1, forHTTPHeaderField: $0) }
        if let body = body {
            request.httpBody = try? JSONSerialization.data(withJSONObject: body)
        }
        return request
    }
}
