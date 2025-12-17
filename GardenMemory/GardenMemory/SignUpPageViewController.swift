import UIKit
import Firebase
import FirebaseAuth

class SignUpPageViewController: UIViewController {
    
    @IBOutlet weak var nameTextField: UITextField!
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    @IBOutlet weak var confirmPasswordTextField: UITextField!
    @IBOutlet weak var createAccountButton: UIButton!
    @IBOutlet weak var signInButton: UIButton!
    
    @IBOutlet weak var containerView: UIView!
    
    private var createAccountGradientLayer: CAGradientLayer?
    private var signInGradientLayer: CAGradientLayer?
    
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
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        createAccountGradientLayer?.frame = createAccountButton.bounds
        signInGradientLayer?.frame = signInButton.bounds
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
        if let container = containerView {
            container.layer.cornerRadius = 40
            container.clipsToBounds = true
        }
        
        setupButtonGradient(for: createAccountButton, layerVar: &createAccountGradientLayer)
        setupButtonGradient(for: signInButton, layerVar: &signInGradientLayer)
        
        view.addSubview(activityIndicator)
        activityIndicator.center = view.center
    }
    
    private func setupButtonGradient(for button: UIButton, layerVar: inout CAGradientLayer?) {
        guard layerVar == nil else { return }
        
        let gradientLayer = CAGradientLayer()
        button.backgroundColor = .clear
        button.layer.cornerRadius = 25
        button.clipsToBounds = true
        button.setTitleColor(.white, for: .normal)
        
        gradientLayer.colors = [
            UIColor(hex: "#FFB583").cgColor,
            UIColor(hex: "#FFA7E3").cgColor,
            UIColor(hex: "#FBADFF").cgColor
        ]
        
        gradientLayer.startPoint = CGPoint(x: 0.0, y: 0.5)
        gradientLayer.endPoint = CGPoint(x: 1.0, y: 0.5)
        gradientLayer.frame = button.bounds
        
        button.layer.insertSublayer(gradientLayer, at: 0)
        layerVar = gradientLayer
    }
    
    
    private func setupTextFields() {
        nameTextField.delegate = self
        emailTextField.delegate = self
        passwordTextField.delegate = self
        confirmPasswordTextField.delegate = self
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        view.addGestureRecognizer(tapGesture)
    }
    
    @objc private func dismissKeyboard() { view.endEditing(true) }
    
    @IBAction func createAccountButtonTapped(_ sender: UIButton) {
        guard let name = nameTextField.text, !name.isEmpty,
              let email = emailTextField.text, !email.isEmpty,
              let password = passwordTextField.text, password.count >= 6,
              let confirm = confirmPasswordTextField.text, password == confirm else {
            showAlert(title: "Error", message: "Please check all fields")
            return
        }
        
        activityIndicator.startAnimating()
        createAccountButton.isEnabled = false
        
        Auth.auth().createUser(withEmail: email, password: password) { [weak self] authResult, error in
            self?.activityIndicator.stopAnimating()
            self?.createAccountButton.isEnabled = true
            
            if let error = error {
                self?.showAlert(title: "Error", message: error.localizedDescription)
                return
            }
            
            let changeRequest = authResult?.user.createProfileChangeRequest()
            changeRequest?.displayName = name
            changeRequest?.commitChanges { _ in
                self?.performSegue(withIdentifier: "showMain", sender: self)
            }
        }
    }
    
    @IBAction func signInButtonTapped(_ sender: UIButton) {
        navigationController?.popViewController(animated: true)
    }
    
    private func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

extension SignUpPageViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField == nameTextField { emailTextField.becomeFirstResponder() }
        else if textField == emailTextField { passwordTextField.becomeFirstResponder() }
        else if textField == passwordTextField { confirmPasswordTextField.becomeFirstResponder() }
        else { textField.resignFirstResponder(); createAccountButtonTapped(createAccountButton) }
        return true
    }
}
