//
//  HomeCoordinator.swift
//  MyRestaurant
//
//  Created by RAM JI DUBEY on 02/08/25.
//

import UIKit
import Combine

final class HomeCoordinator: BaseCoordinator<Void> {
    private let navigationController: UINavigationController
    
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
        super.init()
    }
    
    override func start() -> AnyPublisher<Void, Never> {
        let viewModel = HomeViewModel()
        let controller = HomeViewController(viewModel: viewModel)
        navigationController.setViewControllers([controller], animated: true)
        
        return Empty<Void, Never>(completeImmediately: false).eraseToAnyPublisher()
    }
}
