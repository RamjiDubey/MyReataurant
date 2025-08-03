//
//  UIImageView + Extension.swift
//  MyRestaurant
//
//  Created by RAM JI DUBEY on 01/08/25.
//

import UIKit

extension UIImageView {
    func load(url: URL) {
        DispatchQueue.global().async {
            if let data = try? Data(contentsOf: url),
               let image = UIImage(data: data) {
                DispatchQueue.main.async {
                    self.image = image
                }
            }
        }
    }
}
