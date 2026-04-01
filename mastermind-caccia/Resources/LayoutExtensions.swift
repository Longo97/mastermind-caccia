//
//  LayoutExtensions.swift
//  mastermind-caccia
//
//  Created by Marco Longobardi on 01/04/26.
//

import SwiftUI

// MARK: - View Padding Extensions
extension View {
    /// Padding standard per il contenuto principale
    func defaultContentPadding() -> some View {
        self.padding(.horizontal, UIConstants.Layout.contentHorizontalPadding)
    }
    
    
    /// Padding per modali/overlay
    func modalPadding() -> some View {
        self.padding(UIConstants.Layout.modalPadding)
    }
    
    /// Padding spacing standard
    func standardPadding(_ edges: Edge.Set = .all) -> some View {
        self.padding(edges, UIConstants.Spacing.md)
    }
    
    /// Padding grande
    func largePadding(_ edges: Edge.Set = .all) -> some View {
        self.padding(edges, UIConstants.Spacing.xl)
    }
}

// MARK: - View Corner Radius Extensions
extension View {
    func smallCornerRadius() -> some View {
        self.cornerRadius(UIConstants.CornerRadius.small)
    }
    
    func mediumCornerRadius() -> some View {
        self.cornerRadius(UIConstants.CornerRadius.medium)
    }
    
    func largeCornerRadius() -> some View {
        self.cornerRadius(UIConstants.CornerRadius.large)
    }
    
    func extraLargeCornerRadius() -> some View {
        self.cornerRadius(UIConstants.CornerRadius.extraLarge)
    }
}

// MARK: - View Border Extensions
extension View {
    func accentBorder(width: CGFloat = UIConstants.Border.medium) -> some View {
        self.border(ColorTokens.Accent.primary, width: width)
    }
    
    func gameCardStyle() -> some View {
        self
            .padding(UIConstants.Spacing.md)
            .background(ColorTokens.Background.secondary)
            .accentBorder()
            .largeCornerRadius()
    }
}

// MARK: - Text Modifiers
extension View {
    func headerTextStyle() -> some View {
        self
            .font(.system(size: UIConstants.FontSize.title, weight: .bold))
            .foregroundColor(ColorTokens.Accent.primary)
    }
    
    func subheaderTextStyle() -> some View {
        self
            .font(.system(size: UIConstants.FontSize.body, weight: .regular))
            .foregroundColor(ColorTokens.Text.primary)
    }
    
    func cardTitleStyle() -> some View {
        self
            .font(.system(size: UIConstants.FontSize.headline, weight: .bold))
            .foregroundColor(ColorTokens.Accent.highlight)
    }
    
    func cardTextStyle() -> some View {
        self
            .font(.system(size: UIConstants.FontSize.caption, weight: .regular))
            .foregroundColor(ColorTokens.Text.primary)
    }
}

// MARK: - Button Modifiers
extension View {
    func primaryButtonStyle() -> some View {
        self
            .frame(height: UIConstants.ComponentSize.buttonHeight)
            .frame(width: UIConstants.ComponentSize.buttonWidth)
            .background(ColorTokens.Accent.success)
            .foregroundColor(.white)
            .cornerRadius(UIConstants.CornerRadius.small)
    }
    
    func secondaryButtonStyle() -> some View {
        self
            .frame(maxWidth: .infinity)
            .padding(UIConstants.Spacing.md)
            .background(ColorTokens.Accent.success)
            .foregroundColor(.white)
            .cornerRadius(UIConstants.CornerRadius.small)
    }
}
