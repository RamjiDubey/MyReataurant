//
//  CuisineCardCell.swift
//  MyRestaurant
//
//  Created by RAM JI DUBEY on 01/08/25.
//

import UIKit

final class CuisineCardCell: UICollectionViewCell {
    private let imageView = UIImageView()
    private let nameLabel = UILabel()
    private var cuisine: Cuisine?
    var onTapped: ((Cuisine) -> Void)?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.layer.cornerRadius = 12
        contentView.layer.borderWidth = 1
        contentView.layer.borderColor = UIColor.lightGray.cgColor
        contentView.clipsToBounds = true
        
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        nameLabel.textAlignment = .center
        nameLabel.font = .systemFont(ofSize: 14, weight: .semibold)
        nameLabel.backgroundColor = .lightGray
        
        imageView.translatesAutoresizingMaskIntoConstraints = false
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(imageView)
        contentView.addSubview(nameLabel)
        
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: contentView.topAnchor),
            imageView.heightAnchor.constraint(equalTo: contentView.heightAnchor),
            imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            
            nameLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            nameLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            nameLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            nameLabel.heightAnchor.constraint(equalToConstant: 30)
        ])
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(handleTap))
        contentView.isUserInteractionEnabled = true
        contentView.addGestureRecognizer(tap)
    }
    
    func configure(with cuisine: Cuisine) {
        self.cuisine = cuisine
        nameLabel.text = cuisine.cuisine_name
        if let url = URL(string: cuisine.cuisine_image_url) {
            imageView.load(url: url)
        }
    }
    
    @objc private func handleTap() {
        if let cuisine = cuisine {
            onTapped?(cuisine)
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
