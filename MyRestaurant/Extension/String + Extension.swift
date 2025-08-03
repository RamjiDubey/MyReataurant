//
//  String + Extension.swift
//  MyRestaurant
//
//  Created by RAM JI DUBEY on 03/08/25.
//

import Foundation

extension String {
    func translate() -> String {
        if let path = Bundle.main.path(forResource: localizeDefaultLanguage, ofType: "lproj"), let bundle = Bundle(path: path) {
            return NSLocalizedString(self, bundle: bundle, comment: "")
        } else {
            return self
        }
        //// for listening system default language
        ///currently overridding it
        //return NSLocalizedString(self, comment: "")
    }
}
