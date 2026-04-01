//
//  ColorBoxView.swift
//  mastermind-caccia
//
//  Created by Marco Longobardi on 01/04/26.
//

import SwiftUI

struct ColorBoxView: View {
    let color: GameColor?
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            if let color = color {
                RoundedRectangle(cornerRadius: UIConstants.CornerRadius.large)
                    .fill(color.swiftUIColor)
                    .overlay(
                        RoundedRectangle(cornerRadius: UIConstants.CornerRadius.large)
                            .stroke(ColorTokens.Accent.primary, lineWidth: UIConstants.Border.thick)
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: UIConstants.CornerRadius.large)
                            .stroke(
                                ColorTokens.Accent.primary.opacity(ColorTokens.Opacity.light),
                                lineWidth: UIConstants.Border.medium
                            )
                    )
            } else {
                RoundedRectangle(cornerRadius: UIConstants.CornerRadius.large)
                    .fill(ColorTokens.Background.tertiary)
                    .overlay(
                        RoundedRectangle(cornerRadius: UIConstants.CornerRadius.large)
                            .stroke(ColorTokens.Accent.primary, lineWidth: UIConstants.Border.thick)
                    )
            }
        }
        .scaleEffect(color != nil ? 1.0 : 0.95)
    }
}

#Preview {
    ColorBoxView(color: .red, onTap: {})
        .padding()
        .background(ColorTokens.Background.primary)
}
