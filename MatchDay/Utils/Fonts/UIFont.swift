//
//  UIFont.swift
//  MatchDay
//
//  Created by Marwa Awad on 28.12.2026.
//

import UIKit

enum Fonts {
    static let screenTitle = font("BarlowCondensed-Bold", 38)
    static let chip = font("BarlowCondensed-SemiBold", 15)
    static let weeklyCalenderDate = font("BarlowCondensed-Bold", 22)
    static let dayOfWeek = font("BarlowCondensed-Medium", 13)

    static func registerAll() {
        let urls = Bundle.main.urls(forResourcesWithExtension: "ttf", subdirectory: nil) ?? []
        CTFontManagerRegisterFontURLs(urls as CFArray, .process, true, nil)
    }
}

private extension Fonts {
    static func font(_ name: String, _ size: CGFloat) -> UIFont {
        guard let font = UIFont(name: name, size: size) else {
            assertionFailure("Missing font: \(name)")
            return .systemFont(ofSize: size)
        }
        return font
    }
}
