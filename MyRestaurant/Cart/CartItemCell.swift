//
//  CartItemCell.swift
//  MyRestaurant
//
//  Created by RAM JI DUBEY on 02/08/25.
//

import UIKit

class CartItemCell: UITableViewCell {
    
    let nameLabel = UILabel()
    let unitPriceLabel = UILabel()
    let quantityLabel = UILabel()
    let totalPriceLabel = UILabel()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupUI() {
        nameLabel.font = .boldSystemFont(ofSize: 16)
        unitPriceLabel.font = .systemFont(ofSize: 12)
        unitPriceLabel.textColor = .gray
        quantityLabel.textAlignment = .center
        totalPriceLabel.textAlignment = .right

        let leftStack = UIStackView(arrangedSubviews: [nameLabel, unitPriceLabel])
        leftStack.axis = .vertical

        let mainStack = UIStackView(arrangedSubviews: [leftStack, quantityLabel, totalPriceLabel])
        mainStack.axis = .horizontal
        mainStack.spacing = 8
        mainStack.alignment = .center
        mainStack.distribution = .equalSpacing

        contentView.addSubview(mainStack)
        mainStack.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            mainStack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            mainStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            mainStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            mainStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
        ])
    }

    func configure(with item: CartManager.CartItem) {
        nameLabel.text = item.dish.name
        unitPriceLabel.text = "₹\(item.dish.price ?? "0")"
        quantityLabel.text = "\(item.quantity)"
        if let price = Int(item.dish.price ?? "0") {
            totalPriceLabel.text = "₹\(price * item.quantity)"
        } else {
            totalPriceLabel.text = "₹0"
        }
    }
}
