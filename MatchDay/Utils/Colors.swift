//
//  Colors.swift
//  MatchDay
//
//  Created by Marwa Awad on 28.12.2026.
//

import UIKit

enum Colors {

    // Main
    static let navy = color("Navy")
    static let softNavy = color("Soft Navy")
    static let blue = color("Blue")
    static let lightBlue = color("Light Blue")

    // Neutrals
    static let blueGray = color("Blue Gray")
    static let darkGray = color("Dark Gray")
    static let gray = color("Gray")
    static let silver = color("Silver")
    static let lightGray = color("Light Gray")
    static let paleGray = color("Pale Gray")
    static let offWhite = color("Off White")
    static let white = color("White")

    // Status
    static let red = color("Red")
    static let orange = color("Orange")
    static let burntOrange = color("Burnt Orange")

    // Teams
    static let green = color("Green")
    static let yellow = color("Yellow")
    static let purple = color("Purple")
    static let burgundy = color("Burgundy")

    private static func color(_ name: String) -> UIColor {
        guard let color = UIColor(named: name) else {
            assertionFailure("Missing color in Assets: \(name)")
            return .magenta
        }
        return color
    }
}
