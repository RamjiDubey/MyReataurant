//
//  CheckOutViewController.swift
//  MyRestaurant
//
//  Created by RAM JI DUBEY on 01/08/25.
//

import UIKit

class CheckOutViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    private let tableView = UITableView()
    private let placeOrderButton = UIButton(type: .system)
    private let viewModel = CheckoutViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupViews()
    }

    private func setupViews() {
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.register(CartItemCell.self, forCellReuseIdentifier: "CartItemCell")

        placeOrderButton.setTitle("order_now".translate(), for: .normal)
        placeOrderButton.addTarget(self, action: #selector(placeOrder), for: .touchUpInside)
        placeOrderButton.tintColor = .white
        placeOrderButton.backgroundColor = .darkGray
        placeOrderButton.translatesAutoresizingMaskIntoConstraints = false
        placeOrderButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)

        let stack = UIStackView(arrangedSubviews: [headerVeiw, tableView, placeOrderButton])
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)

        NSLayoutConstraint.activate([
            headerVeiw.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            headerVeiw.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            headerVeiw.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            headerVeiw.heightAnchor.constraint(equalToConstant: 40),
            
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            stack.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            placeOrderButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    private let headerVeiw: UIStackView = {
        let spacer = UIView()
        let backButton = UIButton(type: .system)
        backButton.tintColor = .white
        backButton.setTitle("place_order".translate(), for: .normal)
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
    
    @objc private func backButtonTapped() {
        navigationController?.popViewController(animated: true)
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.cartItems.count + 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.row == viewModel.cartItems.count {
           return totalCell()
        } else {
            let item = viewModel.cartItems[indexPath.row]
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "CartItemCell", for: indexPath) as? CartItemCell else {
                return UITableViewCell()
            }
            cell.configure(with: item)
            return cell
        }
    }
    
    private func totalCell() -> UITableViewCell {
        let cell = UITableViewCell(style: .default, reuseIdentifier: "TotalCell")
        let totalQuantity = viewModel.cartItems.reduce(0) { $0 + $1.quantity }
        let totalPrice = viewModel.total()

        cell.textLabel?.text = "total".translate()
        cell.textLabel?.font = .boldSystemFont(ofSize: 16)

        let quantityLabel = UILabel()
        quantityLabel.text = "\(totalQuantity)"
        quantityLabel.font = .boldSystemFont(ofSize: 16)
        quantityLabel.translatesAutoresizingMaskIntoConstraints = false
        cell.contentView.addSubview(quantityLabel)

        let totalPriceLabel = UILabel()
        totalPriceLabel.text = "₹\(totalPrice)"
        totalPriceLabel.font = .boldSystemFont(ofSize: 16)
        totalPriceLabel.translatesAutoresizingMaskIntoConstraints = false
        totalPriceLabel.textAlignment = .right
        cell.contentView.addSubview(totalPriceLabel)

        NSLayoutConstraint.activate([
            quantityLabel.centerYAnchor.constraint(equalTo: cell.contentView.centerYAnchor),
            quantityLabel.centerXAnchor.constraint(equalTo: cell.contentView.centerXAnchor),
            
            totalPriceLabel.centerYAnchor.constraint(equalTo: cell.contentView.centerYAnchor),
            totalPriceLabel.trailingAnchor.constraint(equalTo: cell.contentView.trailingAnchor, constant: -16)
        ])

        cell.backgroundColor = UIColor.systemGray5

        return cell
    }
    
    @objc private func placeOrder() {
        viewModel.placeOrder { [weak self] success, ref in
            let alert = UIAlertController(title: success ? "order_successful".translate() : "failed".translate(), message: success ? "\("order_placed_ref".translate()) \(ref ?? "")" : "try_again_later".translate(), preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "ok".translate(), style: .default))
            self?.present(alert, animated: true)
        }
    }
}
