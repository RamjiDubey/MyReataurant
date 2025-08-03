//
//  FilteredItemListResponse.swift
//  MyRestaurant
//
//  Created by RAM JI DUBEY on 02/08/25.
//

struct FilteredItemListResponse: Decodable {
    @LosslessValue var response_code: Int?
    @LosslessValue var outcome_code: Int?
    let response_message: String?
    let cuisines: [Cuisine]?
    
    struct Cuisine: Decodable {
        @LosslessValue var cuisine_id: String?
        let cuisine_name: String
        let cuisine_image_url: String
        var items: [Dish]
    }

    struct Dish: Decodable, Hashable {
        let id: Int?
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
}
