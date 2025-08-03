//
//  HomeViewController.swift
//  MyRestaurant
//
//  Created by RAM JI DUBEY on 01/08/25.
//

import UIKit

let localizeUserDefaultKey = "localizeUserDefaultKey"
var localizeDefaultLanguage = "en"

final class HomeViewController: UIViewController, UICollectionViewDataSource, UICollectionViewDelegate {
    
    private let viewModel: HomeViewModel
    
    init(viewModel: HomeViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Home"
        view.backgroundColor = .white
        localizeDefaultLanguage = UserDefaults.standard.string(forKey: localizeUserDefaultKey) ?? "en"
        setupViews()
        bindViewModel()
        refreshLanguage()
    }
    
    private func setupViews() {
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
        
        view.addSubview(cuisineCollectionView)
        view.addSubview(topDishesStackView)
        view.addSubview(cartButton)
        view.addSubview(headerVeiw)
        
        
        cuisineCollectionView.dataSource = self
        cuisineCollectionView.delegate = self
        
        cartButton.addTarget(self, action: #selector(cartButtonTapped), for: .touchUpInside)
        
        NSLayoutConstraint.activate([
            headerVeiw.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            headerVeiw.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            headerVeiw.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            headerVeiw.heightAnchor.constraint(equalToConstant: 40),
            
            cuisineCollectionView.topAnchor.constraint(equalTo: headerVeiw.bottomAnchor, constant: 8),
            cuisineCollectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            cuisineCollectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            cuisineCollectionView.heightAnchor.constraint(equalToConstant: 200),
            
            topDishesStackView.topAnchor.constraint(equalTo: cuisineCollectionView.bottomAnchor, constant: 24),
            topDishesStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            topDishesStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            
            cartButton.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            cartButton.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            cartButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            cartButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            cartButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    private func bindViewModel() {
        viewModel.reloadUI = { [weak self] in
            self?.cuisineCollectionView.reloadData()
            self?.reloadTopDishes()
        }
    }
    
    private let headerVeiw: UIStackView = {
        let labelName = UILabel()
        labelName.text = "Home"
        labelName.textColor = .white
        labelName.translatesAutoresizingMaskIntoConstraints = false
        labelName.font = .boldSystemFont(ofSize: 24)
        
        let threeDotButton = UIButton(type: .system)
        threeDotButton.setImage(UIImage(systemName: "ellipsis"), for: .normal)
        threeDotButton.translatesAutoresizingMaskIntoConstraints = false
        threeDotButton.tintColor = .black
        threeDotButton.addTarget(self, action: #selector(threeDotButtonTapped), for: .touchUpInside)
        
        let stack = UIStackView(arrangedSubviews: [labelName, threeDotButton])
        stack.heightAnchor.constraint(equalToConstant: 50).isActive = true
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.backgroundColor = .systemBlue
        stack.axis = .horizontal
        stack.isLayoutMarginsRelativeArrangement = true
        stack.layoutMargins = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)
        
        return stack
    }()
    
    @objc private func threeDotButtonTapped() {
        let alert = UIAlertController(title: "select_language".translate(), message: nil, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "english".translate(), style: .default, handler: { _ in
            self.englishButtonTapped()
        }))
        alert.addAction(UIAlertAction(title: "hindi".translate(), style: .default, handler: { _ in
            self.hindiButtonTapped()
        }))
        alert.addAction(UIAlertAction(title: "cancel".translate(), style: .cancel))
        present(alert, animated: true)
    }
    
    private let cuisineCollectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 16
        layout.sectionInset = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.register(CuisineCardCell.self, forCellWithReuseIdentifier: "CuisineCardCell")
        return collectionView
    }()
    
    private let cartButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Go to Cart", for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        button.tintColor = .white
        button.translatesAutoresizingMaskIntoConstraints = false
        button.backgroundColor = .darkGray
        return button
    }()
    
    @objc private func cartButtonTapped() {
        let cartVC = CheckOutViewController()
        navigationController?.pushViewController(cartVC, animated: true)
    }
    
    private func reloadTopDishes() {
        topDishesStackView.arrangedSubviews.forEach { $0.removeFromSuperview() }
        
        for dish in viewModel.topDishes {
            let dishView = DishTileView(dish: dish) { [weak self] quantity in
                self?.viewModel.addDishToCart(dish, quantity: quantity)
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
}

extension HomeViewController: UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        viewModel.cuisines.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CuisineCardCell", for: indexPath) as! CuisineCardCell
        let cuisine = viewModel.cuisines[indexPath.item]
        cell.configure(with: cuisine)
        cell.onTapped = { [weak self] cuisine in
            self?.handleCuisineTapped(cuisine)
        }
        return cell
    }
    
    private func handleCuisineTapped(_ cuisine: Cuisine) {
        let screen2 = CartViewController(viewModel: .init(cuisine: cuisine))
        navigationController?.pushViewController(screen2, animated: true)
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.bounds.width - 32
        return CGSize(width: width, height: 200)
    }
    
    @objc private func englishButtonTapped() {
        localizeDefaultLanguage = "en"
        UserDefaults.standard.setValue(localizeDefaultLanguage, forKey: localizeUserDefaultKey)
        refreshLanguage()
    }
    
    @objc private func hindiButtonTapped() {
        localizeDefaultLanguage = "hi"
        UserDefaults.standard.setValue(localizeDefaultLanguage, forKey: localizeUserDefaultKey)
        refreshLanguage()
    }
    
    private func refreshLanguage() {
        if let label = headerVeiw.arrangedSubviews.first as? UILabel {
            label.text = "home_title".translate()
        }
        cartButton.setTitle("cart_button_title".translate(), for: .normal)
        reloadTopDishes()
    }
}
