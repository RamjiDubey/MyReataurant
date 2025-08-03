//
//  CartViewController.swift
//  MyRestaurant
//
//  Created by RAM JI DUBEY on 02/08/25.
//

import UIKit

final class CartViewController: UIViewController, UICollectionViewDelegate {
    
    private let scrollView = UIScrollView()
    private let viewModel: MenuCardViewModel
    
    init(viewModel: MenuCardViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupViews()
        bindViewModel()
    }
    
    private func setBackGround() {
        let backgroundImageView = UIImageView()
        backgroundImageView.image = UIImage(named: "doodleBG")
        backgroundImageView.contentMode = .scaleAspectFill
        backgroundImageView.alpha = .init(0.05)
        backgroundImageView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(backgroundImageView)
        view.sendSubviewToBack(backgroundImageView)
        NSLayoutConstraint.activate([
            backgroundImageView.topAnchor.constraint(equalTo: view.topAnchor),
            backgroundImageView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            backgroundImageView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backgroundImageView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
    }
    
    private func setupViews() {
        setBackGround()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.showsVerticalScrollIndicator = false
        topDishesStackView.translatesAutoresizingMaskIntoConstraints = false
        topDishesStackView.axis = .vertical
        topDishesStackView.spacing = 16
        scrollView.addSubview(topDishesStackView)
        
        view.addSubview(headerVeiw)
        view.addSubview(scrollView)
        view.addSubview(cartButton)
        
        cartButton.addTarget(self, action: #selector(cartButtonTapped), for: .touchUpInside)
        
        NSLayoutConstraint.activate([
            headerVeiw.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            headerVeiw.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            headerVeiw.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            headerVeiw.heightAnchor.constraint(equalToConstant: 40),
            
            scrollView.topAnchor.constraint(equalTo: headerVeiw.bottomAnchor, constant: 16),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: cartButton.topAnchor),
            
            topDishesStackView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            topDishesStackView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor, constant: 16),
            topDishesStackView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor, constant: -16),
            topDishesStackView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            topDishesStackView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor, constant: -32),
            
            cartButton.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            cartButton.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            cartButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            cartButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            cartButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    private func bindViewModel() {
        viewModel.reloadUI = { [weak self] in
            self?.reloadDishes()
        }
    }
    
    private let headerVeiw: UIStackView = {
        let spacer = UIView()
        let backButton = UIButton(type: .system)
        backButton.tintColor = .white
        backButton.setTitle("menu_card".translate(), for: .normal)
        backButton.translatesAutoresizingMaskIntoConstraints = false
        backButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        backButton.setImage(UIImage(systemName: "chevron.left"), for: .normal)
        backButton.imageEdgeInsets = UIEdgeInsets(top: 0, left: -8, bottom: 0, right: 0)
        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
        
        let stack = UIStackView(arrangedSubviews: [backButton, spacer])
        stack.layoutMargins = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 0)
        stack.heightAnchor.constraint(equalToConstant: 50).isActive = true
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.isLayoutMarginsRelativeArrangement = true
        stack.backgroundColor = .systemBlue
        stack.axis = .horizontal
        return stack
    }()
    
    private let cartButton: UIButton = {
        let button = UIButton(type: .system)
        button.tintColor = .white
        button.backgroundColor = .darkGray
        button.setTitle("proceed_to_checkout".translate(), for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        return button
    }()
    
    @objc private func cartButtonTapped() {
        let cartVC = CheckOutViewController()
        navigationController?.pushViewController(cartVC, animated: true)
    }
    
    private func reloadDishes() {
        for dish in viewModel.dishes {
            let dishView = DishTileView(dish: .init(id: String(dish.id ?? 0),
                                                    name: dish.name,
                                                    image_url: dish.image_url,
                                                    price: nil,
                                                    rating: nil)) { [weak self] quantity in
                self?.viewModel.addDishToCart(.init(id: String(dish.id ?? 0),
                                                    name: dish.name,
                                                    image_url: dish.image_url,
                                                    price: dish.price, 
                                                    rating: dish.rating), quantity: quantity)
            }
            topDishesStackView.addArrangedSubview(dishView)
        }
    }
    
    private let topDishesStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    @objc private func backButtonTapped() {
        navigationController?.popViewController(animated: true)
    }
}
