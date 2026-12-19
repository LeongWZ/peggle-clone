import UIKit

class MainMenuViewController: UIViewController {

    @IBOutlet private var darkModeSwitch: UISwitch!

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "Privacy Policy",
            style: .plain,
            target: self,
            action: #selector(showPrivacyPolicy)
        )
        darkModeSwitch.registerForTraitChanges([UITraitUserInterfaceStyle.self]) { (toggle: UISwitch, _) in
            toggle.isOn = toggle.traitCollection.userInterfaceStyle == .dark
        }
    }

    override func viewIsAppearing(_ animated: Bool) {
        super.viewIsAppearing(animated)
        darkModeSwitch.isOn = darkModeSwitch.traitCollection.userInterfaceStyle == .dark
    }

    @IBAction private func onDarkModeSwitchChanged(_ sender: UISwitch) {
        let themeManager = ThemeManager.getInstance()

        if sender.isOn {
            themeManager.activate(theme: DarkTheme.getInstance(), window: view.window)
        } else {
            themeManager.activate(theme: LightTheme.getInstance(), window: view.window)
        }
    }

    @objc private func showPrivacyPolicy() {
        let policy = """
        Pinshot Foundry does not collect, transmit, or share your personal data.
        The game does not require an account and contains no advertising or analytics.

        Levels you create are saved on your iPad. Deleting the app removes its local data.
        """
        let alert = UIAlertController(title: "Privacy Policy", message: policy, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Done", style: .cancel))
        present(alert, animated: true)
    }
}
