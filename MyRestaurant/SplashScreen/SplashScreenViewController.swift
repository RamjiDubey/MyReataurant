//
//  SplashScreenViewController.swift
//  MyRestaurant
//
//  Created by RAM JI DUBEY on 02/08/25.
//

import UIKit

final class SplashScreenViewController: UIViewController {
    
    private let viewModel: SplashScreenViewModel
    
    init(viewModel: SplashScreenViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        navigationController?.setNavigationBarHidden(true, animated: false)
    }
    
    private func setupUI() {
            let animationView = LottieAnimationView { [weak self] _ in
                self?.viewModel.animationCompleted = true
            }

            animationView.pinToEdges(of: view) 
        }
}
