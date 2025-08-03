//
//  APIService.swift
//  MyRestaurant
//
//  Created by RAM JI DUBEY on 01/08/25.
//

import Foundation

final class APIService {
    static let shared = APIService()
    private init() {}
    
    func fetchCuisines(page: Int = 1, count: Int = 10, completion: @escaping ([Cuisine]?) -> Void) {
        guard let request = Request.cuisines(page: page, count: count).urlRequest else { return }
        
        URLSession.shared.dataTask(with: request) { data, _, _ in
            guard let data = data else { return }
            do {
                let response = try JSONDecoder().decode(CuisineResponse.self, from: data)
                DispatchQueue.main.async {
                    completion(response.cuisines)
                }
            } catch {
                print("Decoding error: \(error)")
            }
        }.resume()
    }
    
    func fetchDish(itemId: Int, completion: @escaping (DishResponseModel?) -> Void) {
        guard let request = Request.dish(itemId: itemId).urlRequest else { return }
        
        URLSession.shared.dataTask(with: request) { data, _, _ in
            guard let data = data else { return }
            do {
                let response = try JSONDecoder().decode(DishResponseModel.self, from: data)
                DispatchQueue.main.async {
                    completion(response)
                }
            } catch {
                print("Decoding error: \(error)")
                completion(nil)
            }
        }.resume()
    }
    
    func fetchFilteredDishes(
        cuisineTypes: [String]? = ["Chinese"],
        minPrice: Int? = nil,
        maxPrice: Int? = nil,
        minRating: Int? = nil,
        completion: @escaping (FilteredItemListResponse?) -> Void
    ) {
        guard let request = Request.filteredDishes(cuisineTypes: cuisineTypes, minPrice: minPrice, maxPrice: maxPrice, minRating: minRating).urlRequest else {
            print(" No filters provided")
            completion(nil)
            return
        }
        
        URLSession.shared.dataTask(with: request) { data, _, _ in
            guard let data = data else { return }
            do {
                let response = try JSONDecoder().decode(FilteredItemListResponse.self, from: data)
                DispatchQueue.main.async {
                    completion(response)
                }
            } catch {
                print("Decoding error: \(error)")
                completion(nil)
            }
        }.resume()
    }
    
    func placeOrder(items: [CartManager.CartItem], completion: @escaping (Bool, String?) -> Void) {
        guard let request = Request.placeOrder(items: items).urlRequest else {
            completion(false, nil)
            return
        }
        
        URLSession.shared.dataTask(with: request) { data, urlResponse, error in
            guard let data = data else {
                completion(false, nil)
                return
            }
            do {
                let response = try JSONDecoder().decode(OrderPlacedResponse.self, from: data)
                DispatchQueue.main.async {
                    completion(true, response.txn_ref_no)
                }
            } catch {
                print("Decoding error: \(error)")
                completion(false, nil)
            }
        }.resume()
    }
}
