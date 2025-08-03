//
//  DishTileView.swift
//  MyRestaurant
//
//  Created by RAM JI DUBEY on 01/08/25.
//

import UIKit

final class DishTileView: UIView {
    private let imageView = UIImageView()
    private let nameLabel = UILabel()
    private let priceLabel = UILabel()
    private let ratingLabel = UILabel()
    let buttonWidth: CGFloat = 40
    private let addButton = UIButton(type: .system)
    
    private var onAddTapped: ((Int) -> Void)?
    
    init(dish: Dish, onAddTapped: @escaping (Int) -> Void) {
        super.init(frame: .zero)
        self.onAddTapped = onAddTapped
        setupViews()
        configure(with: dish)
    }
    
    private func setupViews() {
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        
        nameLabel.font = .boldSystemFont(ofSize: 14)
        priceLabel.font = .systemFont(ofSize: 13)
        ratingLabel.font = .systemFont(ofSize: 12)
        plusButton.addTarget(self, action: #selector(increaseQuantity), for: .touchUpInside)
        minusButton.addTarget(self, action: #selector(decreaseQuantity), for: .touchUpInside)
        
        let quantityStack = UIStackView(arrangedSubviews: [minusButton, quantityLabel, plusButton])
        quantityStack.translatesAutoresizingMaskIntoConstraints = false
        quantityStack.axis = .horizontal
        quantityStack.alignment = .center
        
        let stack = UIStackView(arrangedSubviews: [nameLabel, priceLabel, ratingLabel])
        stack.axis = .vertical
        stack.spacing = 4
        
        let fullStack = UIStackView(arrangedSubviews: [imageView, stack, quantityStack])
        fullStack.axis = .horizontal
        fullStack.spacing = 12
        fullStack.translatesAutoresizingMaskIntoConstraints = false
        addSubview(fullStack)
        
        NSLayoutConstraint.activate([
            fullStack.topAnchor.constraint(equalTo: topAnchor),
            fullStack.bottomAnchor.constraint(equalTo: bottomAnchor),
            fullStack.leadingAnchor.constraint(equalTo: leadingAnchor),
            fullStack.trailingAnchor.constraint(equalTo: trailingAnchor),
            imageView.widthAnchor.constraint(equalToConstant: 80),
            imageView.heightAnchor.constraint(equalToConstant: 80)
        ])
        NSLayoutConstraint.activate([
            minusButton.widthAnchor.constraint(equalToConstant: buttonWidth),
            quantityLabel.widthAnchor.constraint(equalToConstant: buttonWidth),
            plusButton.widthAnchor.constraint(equalToConstant: buttonWidth),
            
            minusButton.heightAnchor.constraint(equalToConstant: 32),
            quantityLabel.heightAnchor.constraint(equalToConstant: 32),
            plusButton.heightAnchor.constraint(equalToConstant: 32)
        ])
    }
    
    private let quantityLabel: UILabel = {
        let label = UILabel()
        label.text = "add".translate()
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 16, weight: .medium)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    
    private let minusButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("-", for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 20)
        button.tintColor = .systemBlue
        return button
    }()
    
    private let plusButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("+", for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 20)
        button.tintColor = .systemBlue
        return button
    }()
    
    private func configure(with dish: Dish) {
        nameLabel.text = dish.name

        if let price = dish.price {
            priceLabel.text = "₹\(price)"
            priceLabel.isHidden = false
        } else {
            priceLabel.isHidden = true
        }

        if let rating = dish.rating {
            ratingLabel.text = "⭐️ \(rating)"
            ratingLabel.isHidden = false
        } else {
            ratingLabel.isHidden = true
        }

        if let url = URL(string: dish.image_url) {
            imageView.load(url: url)
        }
    }

    @objc private func addTapped() {
        onAddTapped?(1)
    }
    
    @objc private func increaseQuantity() {
        onAddTapped?(1)
    }
    
    @objc private func decreaseQuantity() {
        onAddTapped?(-1)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
