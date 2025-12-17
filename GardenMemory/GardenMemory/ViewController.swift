//
//  ViewController.swift
//  GardenMemory
//
//  Created by Leila on 10.12.2025.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var buttonAdd: UIButton!
    @IBOutlet weak var buttonGallery: UIButton!
    @IBOutlet weak var buttonMap: UIButton!
    @IBOutlet weak var buttonSettings: UIButton!
    @IBOutlet weak var viewButtons: UIView!
    @IBOutlet weak var viewFlowers: UIView!
    
    private var buttonGradientLayers: [CAGradientLayer] = []
    private var backgroundGradientLayer: CAGradientLayer?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupGradientBackground()
        viewButtons.layer.borderWidth = 3
        viewButtons.layer.borderColor = UIColor(hex: "#FFFFFF").cgColor
        viewButtons.layer.shadowColor = UIColor.black.cgColor
        viewButtons.layer.shadowOffset = CGSize(width: 0, height: -3)
        viewButtons.layer.shadowRadius = 10
        viewButtons.layer.shadowOpacity = 0.15
        viewButtons.layer.masksToBounds = false
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        // Настройка кнопок с градиентами
        setupButtonWithGradient(buttonAdd, colors: [UIColor(hex: "#FFB583"), UIColor(hex: "#FDCFFA")])
        setupButtonWithGradient(buttonGallery, colors: [UIColor(hex: "#FFB583"), UIColor(hex: "#FDCFFA")])
        setupButtonWithGradient(buttonMap, colors: [UIColor(hex: "#FFB583"), UIColor(hex: "#FDCFFA")])
        setupButtonWithGradient(buttonSettings, colors: [UIColor(hex: "#FFB583"), UIColor(hex: "#FDCFFA")])
        
        backgroundGradientLayer?.frame = view.bounds
    }
    
    private func setupButtonWithGradient(_ button: UIButton, colors: [UIColor]) {
        let cornerRadius = min(button.frame.width, button.frame.height) / 2
        button.layer.cornerRadius = cornerRadius
        button.clipsToBounds = true
        button.backgroundColor = .clear
        
        let gradientLayer = CAGradientLayer()
        gradientLayer.frame = button.bounds
        gradientLayer.colors = colors.map { $0.cgColor }
        gradientLayer.startPoint = CGPoint(x: 0, y: 0)
        gradientLayer.endPoint = CGPoint(x: 1, y: 1)
        gradientLayer.cornerRadius = cornerRadius
        
        button.layer.insertSublayer(gradientLayer, at: 0)
        
        button.setTitleColor(.white, for: .normal)
        button.tintColor = .white
    }
    
    // MARK: - Setup Gradient Background
    private func setupGradientBackground() {
        let gradientLayer = CAGradientLayer()
        gradientLayer.frame = view.bounds
        
        // Переливающиеся цвета
        gradientLayer.colors = [
            UIColor(hex: "#BFECFF").cgColor,
            UIColor(hex: "#FFE0F4").cgColor,
            UIColor(hex: "#FFCEAD").cgColor
        ]
        
        // Направление градиента (диагональ)
        gradientLayer.startPoint = CGPoint(x: 0, y: 0)
        gradientLayer.endPoint = CGPoint(x: 1, y: 1)
        
        // Позиции для более плавного перехода
        gradientLayer.locations = [0.0, 0.5, 1.0]
        
        view.layer.insertSublayer(gradientLayer, at: 0)
        backgroundGradientLayer = gradientLayer
        
        // Добавляем анимацию переливания
        animateGradient(gradientLayer: gradientLayer)
    }
    
    // MARK: - Gradient Animation
    private func animateGradient(gradientLayer: CAGradientLayer) {
        let animation = CABasicAnimation(keyPath: "colors")
        
        animation.fromValue = [
            UIColor(hex: "#BFECFF").cgColor,
            UIColor(hex: "#FFE0F4").cgColor,
            UIColor(hex: "#FFCEAD").cgColor
        ]
        
        animation.toValue = [
            UIColor(hex: "#FFCEAD").cgColor,
            UIColor(hex: "#BFECFF").cgColor,
            UIColor(hex: "#FFE0F4").cgColor
        ]
        
        animation.duration = 3.0
        animation.autoreverses = true
        animation.repeatCount = .infinity
        
        gradientLayer.add(animation, forKey: "colorChange")
    }
    
}

// HEX extension
extension UIColor {
    convenience init(hex: String, alpha: CGFloat = 1.0) {
        var hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        hexSanitized = hexSanitized.replacingOccurrences(of: "#", with: "")
        var rgb: UInt64 = 0
        Scanner(string: hexSanitized).scanHexInt64(&rgb)
        let r = CGFloat((rgb & 0xFF0000) >> 16) / 255.0
        let g = CGFloat((rgb & 0x00FF00) >> 8) / 255.0
        let b = CGFloat(rgb & 0x0000FF) / 255.0
        self.init(red: r, green: g, blue: b, alpha: alpha)
    }
}
