//
//  SplashScreenViewModel.swift
//  MyRestaurant
//
//  Created by RAM JI DUBEY on 02/08/25.
//

import Combine
import Foundation

final class SplashScreenViewModel {
    let dismissEvent = PassthroughSubject<Void, Never>()
    var animationCompleted: Bool = false {
        didSet {
            navigateToScreen()
        }
    }
    
    func navigateToScreen() {
        DispatchQueue.main.async {
            self.dismissEvent.send(())
        }
    }
    
    deinit {
        print("SplashScreenViewModel Deinitiialized")
    }
    
}
