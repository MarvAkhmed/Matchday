//
//  ViewController.swift
//  MatchDay
//
//  Created by Marwa Awad on 28.12.2026.
//

import UIKit

class MainTabBarController: UITabBarController {

    override func viewDidLoad() {
        super.viewDidLoad()
        setColors()
        viewControllers = [
            makeTab(MatchesViewController(), title: "Matches", icon: "calendar"),
            makeTab(TeamsViewController(), title: "Teams", icon: "shield"),
            makeTab(CompareViewController(), title: "Compare", icon: "arrow.left.arrow.right")
        ]
    }
}

private extension MainTabBarController {
    func setColors() {
        tabBar.tintColor = Colors.blue
        tabBar.unselectedItemTintColor = Colors.darkGray
    }

    func makeTab(_ root: UIViewController, title: String, icon: String) -> UINavigationController {
        root.title = title
        let navigation = UINavigationController(rootViewController: root)
        navigation.tabBarItem = UITabBarItem(title: title, image: UIImage(systemName: icon), selectedImage: nil)
        return navigation
    }
}

