import UIKit
import Firebase
import FirebaseAuth

class MainViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        
        // Получаем информацию о текущем пользователе
        if let user = Auth.auth().currentUser {
            print("Logged in as: \(user.email ?? "")")
            print("Display name: \(user.displayName ?? "No name")")
        }
    }
    
    private func setupUI() {
        title = "Memory Garden"
        
        // Добавляем кнопку выхода
        let logoutButton = UIBarButtonItem(title: "Logout",
                                          style: .plain,
                                          target: self,
                                          action: #selector(logoutTapped))
        navigationItem.rightBarButtonItem = logoutButton
    }
    
    @objc private func logoutTapped() {
        let alert = UIAlertController(title: "Logout",
                                     message: "Are you sure you want to logout?",
                                     preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Logout", style: .destructive) { [weak self] _ in
            self?.performLogout()
        })
        
        present(alert, animated: true)
    }
    
    private func performLogout() {
        do {
            try Auth.auth().signOut()
            
            // Возвращаемся к начальному экрану
            navigationController?.popToRootViewController(animated: true)
            
        } catch let error {
            print("Error signing out: \(error.localizedDescription)")
            
            let alert = UIAlertController(title: "Error",
                                        message: "Failed to logout. Please try again.",
                                        preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
        }
    }
}
