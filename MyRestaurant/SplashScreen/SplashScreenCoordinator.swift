//
//  SplashScreenCoordinator.swift
//  MyRestaurant
//
//  Created by RAM JI DUBEY on 02/08/25.
//

import UIKit
import Combine

final class SplashScreenCoordinator: BaseCoordinator<Void> {
    
    private let navigationController: UINavigationController
    private let dismissEvent = PassthroughSubject<Void, Never>()
    
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
        super.init()
    }
    
    override func start() -> AnyPublisher<Void, Never> {
        let viewModel = SplashScreenViewModel()
        let controller = SplashScreenViewController(viewModel: viewModel)
        navigationController.setViewControllers([controller], animated: true)
        
        return viewModel.dismissEvent
            .eraseToAnyPublisher()
    }
}
