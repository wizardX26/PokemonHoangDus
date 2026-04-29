//
//  PokemonItemView.swift
//  PikachuHoangDus
//
//  Created by Nguyễn Đức Hùng - Amobear on 29/4/26.
//

import UIKit
import Kingfisher

class PokemonItemView: UIView {

    @IBOutlet var contentView: UIView!
    @IBOutlet weak var stackView: UIStackView!
    
    @IBOutlet var outerImageView: [UIView]!
    @IBOutlet var imageView: [UIImageView]!
    
    
    @IBOutlet weak var outerHeartView: UIView!
    @IBOutlet weak var heartImageView: UIImageView!
    
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var typeLabel: UILabel!
    @IBOutlet weak var weightLabel: UILabel!
    @IBOutlet weak var heightLabel: UILabel!
    
    /*
    // Only override draw() if you perform custom drawing.
    // An empty implementation adversely affects performance during animation.
    override func draw(_ rect: CGRect) {
        // Drawing code
    }
    */
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        commonInit()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        commonInit()
    }
    
    fileprivate func commonInit() {
        let bundle = Bundle(for: Self.self)
        bundle.loadNibNamed("PokemonItemView", owner: self)
        
        addSubview(self.contentView)
        self.contentView.frame = self.bounds
        self.contentView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
    }
}

extension PokemonItemView {
    func configView(with pokemon: Pokemon) {
        let urls = pokemon.sprites.allURLs
        for (index, imageView) in self.imageView.enumerated() {
            guard index < urls.count, let url = URL(string: urls[index]) else {
                imageView.image = nil
                continue
            }
            
            imageView.kf.setImage(
                with: url,
                placeholder: UIImage(named: ""),
                options: [
                    .transition(.fade(0.3)),
                    .cacheOriginalImage
                ]
            )
        }
        
        self.nameLabel.text = pokemon.capitalizedName
        self.typeLabel.text = "Type (s): \(pokemon.typeLabel)"
        self.weightLabel.text = "Weight: \(pokemon.weight) kg"
        self.heightLabel.text = "Height: \(pokemon.height) m"
    }
}
