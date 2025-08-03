//
//  OrderPlacedResponse.swift
//  MyRestaurant
//
//  Created by RAM JI DUBEY on 02/08/25.
//

struct OrderPlacedResponse: Decodable {
    let response_code: Int?
    let outcome_code: Int?
    let response_message: String?
    let txn_ref_no: String?
}
