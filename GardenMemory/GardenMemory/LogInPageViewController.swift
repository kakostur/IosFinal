import UIKit
import Firebase
import FirebaseAuth
import Lottie

class LogInPageViewController: UIViewController {
    
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    @IBOutlet weak var loginButton: UIButton!
    @IBOutlet weak var createAccountButton: UIButton!
    @IBOutlet weak var containerView: UIView!
    
    private var loginButtonGradientLayer: CAGradientLayer?
    
    private let sunAnimationView: LottieAnimationView = {
        let animation = LottieAnimationView(name: "Sun")
        animation.contentMode = .scaleAspectFit
        animation.loopMode = .loop
        animation.animationSpeed = 0.8
        return animation
    }()
    
    private let activityIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(style: .large)
        indicator.color = .systemPurple
        indicator.hidesWhenStopped = true
        return indicator
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupBackground()
        setupUI()
        setupTextFields()
        setupSunAnimation()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        loginButtonGradientLayer?.frame = loginButton.bounds
    }
    
    private func setupBackground() {
        let gradientLayer = CAGradientLayer()
        gradientLayer.frame = view.bounds
        gradientLayer.colors = [
            UIColor(hex: "#BFECFF").cgColor,
            UIColor(hex: "#FFE0F4").cgColor,
            UIColor(hex: "#FFCEAD").cgColor
        ]
        gradientLayer.startPoint = CGPoint(x: 0.5, y: 0)
        gradientLayer.endPoint = CGPoint(x: 0.5, y: 1)
        view.layer.insertSublayer(gradientLayer, at: 0)
    }
    
    private func setupUI() {
        containerView.layer.cornerRadius = 40
        containerView.clipsToBounds = true
        
        setupLoginButtonGradient()
        
        createAccountButton.layer.cornerRadius = 25
        createAccountButton.layer.borderWidth = 2
        createAccountButton.layer.borderColor = UIColor.systemPurple.cgColor
        createAccountButton.backgroundColor = .white
        createAccountButton.setTitleColor(.systemPurple, for: .normal)
        
        view.addSubview(activityIndicator)
        activityIndicator.center = view.center
    }
    
    private func setupSunAnimation() {
        sunAnimationView.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(sunAnimationView)
        
        NSLayoutConstraint.activate([
            sunAnimationView.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
            sunAnimationView.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 30),
            sunAnimationView.heightAnchor.constraint(equalToConstant: 80),
            sunAnimationView.widthAnchor.constraint(equalToConstant: 80)
        ])
        
        sunAnimationView.play()
    }
    
    private func setupLoginButtonGradient() {
        guard loginButtonGradientLayer == nil else { return }
        let gradientLayer = CAGradientLayer()
        
        loginButton.backgroundColor = .clear
        loginButton.layer.cornerRadius = 25
        loginButton.clipsToBounds = true
        
        gradientLayer.colors = [
            UIColor(hex: "#FFB583").cgColor,
            UIColor(hex: "#FFA7E3").cgColor,
            UIColor(hex: "#FBADFF").cgColor
        ]
        gradientLayer.startPoint = CGPoint(x: 0.0, y: 0.5)
        gradientLayer.endPoint = CGPoint(x: 1.0, y: 0.5)
        gradientLayer.frame = loginButton.bounds
        
        loginButton.layer.insertSublayer(gradientLayer, at: 0)
        self.loginButtonGradientLayer = gradientLayer
    }

    private func setupTextFields() {
        emailTextField.delegate = self
        passwordTextField.delegate = self
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        view.addGestureRecognizer(tapGesture)
    }
    
    @objc private func dismissKeyboard() { view.endEditing(true) }
    
    @IBAction func loginButtonTapped(_ sender: UIButton) {
        guard let email = emailTextField.text, !email.isEmpty,
              let password = passwordTextField.text, !password.isEmpty else {
            showAlert(title: "Error", message: "Please fill in all fields")
            return
        }
        
        activityIndicator.startAnimating()
        loginButton.isEnabled = false
        
        Auth.auth().signIn(withEmail: email, password: password) { [weak self] authResult, error in
            guard let self = self else { return }
            self.activityIndicator.stopAnimating()
            self.loginButton.isEnabled = true
            
            if let error = error {
                self.showAlert(title: "Login Error", message: error.localizedDescription)
                return
            }
            
            print("Successfully logged in!")
            self.performSegue(withIdentifier: "goToMain", sender: self)
        }
    }
    
    @IBAction func createAccountButtonTapped(_ sender: UIButton) {
        performSegue(withIdentifier: "showSignUp", sender: self)
    }
    
    func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

extension LogInPageViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField == emailTextField {
            passwordTextField.becomeFirstResponder()
        } else {
            textField.resignFirstResponder()
            loginButtonTapped(loginButton)
        }
        return true
    }
}

extension UIColor {
    convenience init(hex: String) {
        var hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        hexSanitized = hexSanitized.replacingOccurrences(of: "#", with: "")
        var rgb: UInt64 = 0
        Scanner(string: hexSanitized).scanHexInt64(&rgb)
        let r = CGFloat((rgb & 0xFF0000) >> 16) / 255.0
        let g = CGFloat((rgb & 0x00FF00) >> 8) / 255.0
        let b = CGFloat(rgb & 0x0000FF) / 255.0
        self.init(red: r, green: g, blue: b, alpha: 1.0)
    }
}
