//
//  ColorTokens.swift
//  mastermind-caccia
//
//  Created by Marco Longobardi on 01/04/26.
//


import SwiftUI

struct ColorTokens {
    // MARK: - Background
    struct Background {
        static let primary = Color("BackgroundPrimary")
        static let secondary = Color("BackgroundSecondary")
        static let tertiary = Color("BackgroundTertiary")
    }
    
    // MARK: - Text
    struct Text {
        static let primary = Color("TextPrimary")
        static let secondary = Color("TextSecondary")
    }
    
    // MARK: - Accents
    struct Accent {
        static let primary = Color("AccentPrimary")
        static let success = Color("AccentSuccess")
        static let warning = Color("AccentWarning")
        static let error = Color("AccentError")
        static let highlight = Color("AccentHighlight")
    }
    
    // MARK: - Opacity
    struct Opacity {
        static let light: Double = 0.3
        static let medium: Double = 0.5
        static let heavy: Double = 0.7
    }
    
    // MARK: - Game Colors (da Assets)
    enum Game: String, CaseIterable {
        case red = "GameColorRed"
        case blue = "GameColorBlue"
        case green = "GameColorGreen"
        case yellow = "GameColorYellow"
        case purple = "GameColorPurple"
        case orange = "GameColorOrange"
        case pink = "GameColorPink"
        
        var swiftUIColor: SwiftUI.Color {
            Color(self.rawValue)
        }
    }
}