//
//  UIConstants.swift
//  mastermind-caccia
//
//  Created by Marco Longobardi on 01/04/26.
//

import SwiftUI

/// Sistema centralizzato di design tokens
struct UIConstants {
    // MARK: - Spacing & Padding
    struct Spacing {
        static let xs: CGFloat = 8
        static let sm: CGFloat = 12
        static let md: CGFloat = 16
        static let lg: CGFloat = 20
        static let xl: CGFloat = 30
        static let xxl: CGFloat = 40
    }
    
    // MARK: - Corner Radius
    struct CornerRadius {
        static let small: CGFloat = 8
        static let medium: CGFloat = 12
        static let large: CGFloat = 15
        static let extraLarge: CGFloat = 20
    }
    
    // MARK: - Border Width
    struct Border {
        static let thin: CGFloat = 1
        static let medium: CGFloat = 2
        static let thick: CGFloat = 3
    }
    
    // MARK: - Font Sizes
    struct FontSize {
        static let caption: CGFloat = 12
        static let body: CGFloat = 16
        static let headline: CGFloat = 18
        static let title: CGFloat = 24
        static let largeTitle: CGFloat = 32
        static let emoji: CGFloat = 40
        static let headerEmoji: CGFloat = 80
    }
    
    // MARK: - Component Sizes
    struct ComponentSize {
        // Color Boxes
        static let colorBoxHeight: CGFloat = 100
        static let colorBoxGap: CGFloat = 20
        
        // Buttons
        static let buttonHeight: CGFloat = 60
        static let buttonWidth: CGFloat = 200
        
        // Cards
        static let cardMinHeight: CGFloat = 120
        
        // Color Dots (nei pallini)
        static let dotSize: CGFloat = 20
        static let dotGap: CGFloat = 8
        
        // History View
        static let historyMaxHeight: CGFloat = 450
    }
    
    // MARK: - Layout
    struct Layout {
        static let headerTopPadding: CGFloat = 40
        static let headerBottomPadding: CGFloat = 30
        static let contentHorizontalPadding: CGFloat = 40
        static let contentBottomPadding: CGFloat = 30
        
        // Modal/Overlay
        static let modalPadding: CGFloat = 40
        static let modalOverlayOpacity: CGFloat = 0.7
    }
    
    // MARK: - Animations
    struct Animation {
        static let defaultDuration: Double = 0.2
        static let modalDuration: Double = 0.3
    }
}
