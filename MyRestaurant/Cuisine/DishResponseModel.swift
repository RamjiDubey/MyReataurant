//
//  DishResponseModel.swift
//  MyRestaurant
//
//  Created by RAM JI DUBEY on 01/08/25.
//

struct DishResponseModel: Decodable {
    let response_code: Int?
    let outcome_code: Int?
    let response_message: String?
    let cuisine_id: String?
    let cuisine_name: String?
    let cuisine_image_url: String?
    let item_id: Int?
    let item_name: String?
    let item_price: Int?
    let item_rating: Double?
    let item_image_url: String?
}
