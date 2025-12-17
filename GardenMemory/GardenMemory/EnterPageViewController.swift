import UIKit
import Lottie



class EnterPageViewController: UIViewController {
    

    @IBOutlet weak var enterButton: UIButton!
    
    private var lottieAnimationView: LottieAnimationView?
    private var buttonGradientLayer: CAGradientLayer?
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        addLottieAnimation()
        
        
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
        lottieAnimationView?.play()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
        lottieAnimationView?.stop()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        buttonGradientLayer?.frame = enterButton.bounds
    }
    
    
    private func setupUI() {
        
        let gradientLayer = CAGradientLayer()
        gradientLayer.frame = view.bounds
        
        gradientLayer.colors = [
            UIColor(hex: "#BFECFF").cgColor,
            UIColor(hex: "#FFE0F4").cgColor,
            UIColor(hex: "#FFCEAD").cgColor
        ]
        view.layer.insertSublayer(gradientLayer, at: 0)
        
        if enterButton != nil {
                     setupEnterButtonGradient()
                }
    }
    
    private func setupEnterButtonGradient() {
        let gradientLayer = CAGradientLayer()
        
        // Цвета градиента кнопки: FFB583 -> FFA7E3 -> FBADFF
        gradientLayer.colors = [
            UIColor(hex: "#FFB583").cgColor,
            UIColor(hex: "#FFA7E3").cgColor,
            UIColor(hex: "#FBADFF").cgColor
        ]
        
        gradientLayer.startPoint = CGPoint(x: 0.0, y: 0.5)
        gradientLayer.endPoint = CGPoint(x: 1.0, y: 0.5)
        
        enterButton.layer.cornerRadius = 25
        enterButton.clipsToBounds = true
        enterButton.setTitleColor(.white, for: .normal)
        
        gradientLayer.frame = enterButton.bounds
        enterButton.layer.insertSublayer(gradientLayer, at: 0)
        
        self.buttonGradientLayer = gradientLayer
    }
    
    
    private func addLottieAnimation() {
        
        let animationView = LottieAnimationView(name: "Flower")
        let size: CGFloat = 180
        
        animationView.contentMode = .scaleAspectFit
        animationView.loopMode = .loop
        
        animationView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(animationView)
        
        NSLayoutConstraint.activate([
            animationView.widthAnchor.constraint(equalToConstant: size),
            animationView.heightAnchor.constraint(equalToConstant: size),
            animationView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            animationView.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -100)
        ])
        
        self.lottieAnimationView = animationView
    }
    
    
    @IBAction func enterButtonTapped(_ sender: UIButton) {
        lottieAnimationView?.stop()
        
    }
}
