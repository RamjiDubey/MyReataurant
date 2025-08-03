//
//  CuisineResponseModel.swift
//  MyRestaurant
//
//  Created by RAM JI DUBEY on 01/08/25.
//

struct CuisineResponse: Decodable {
    let response_code: Int?
    let outcome_code: Int?
    let response_message: String?
    let page: Int?
    let count: Int?
    let total_pages: Int?
    let total_items: Int?
    let cuisines: [Cuisine]?
}

struct Cuisine: Decodable {
    @LosslessValue var cuisine_id: String?
    let cuisine_name: String
    let cuisine_image_url: String
    var items: [Dish]
}

struct Dish: Decodable, Hashable {
    let id: String?
    let name: String
    let image_url: String
    let price: String?
    let rating: String?

    static func == (lhs: Dish, rhs: Dish) -> Bool {
        return lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

