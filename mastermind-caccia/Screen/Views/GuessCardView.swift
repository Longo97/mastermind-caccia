//
//  GuessCardView.swift
//  mastermind-caccia
//
//  Created by Marco Longobardi on 01/04/26.
//

import SwiftUI

struct GuessCardView: View {
    let guess: Guess
    
    var body: some View {
        VStack(alignment: .leading, spacing: UIConstants.Spacing.md) {
            // Header del tentativo
            VStack(alignment: .leading, spacing: UIConstants.Spacing.sm) {
                HStack {
                    Text("Tentativo #\(guess.attemptNumber)")
                        .cardTitleStyle()
                    Spacer()
                }
                
                // Colori scelti
                HStack(spacing: UIConstants.ComponentSize.dotGap) {
                    ForEach(guess.colors, id: \.self) { color in
                        Circle()
                            .fill(color.swiftUIColor)
                            .frame(
                                width: UIConstants.ComponentSize.dotSize,
                                height: UIConstants.ComponentSize.dotSize
                            )
                            .overlay(
                                Circle()
                                    .stroke(ColorTokens.Accent.primary, lineWidth: UIConstants.Border.thin)
                            )
                    }
                }
                .padding(.vertical, UIConstants.Spacing.sm)
            }
            
            Divider()
                .background(
                    ColorTokens.Accent.primary.opacity(ColorTokens.Opacity.light)
                )
            
            // Feedback
            VStack(alignment: .leading, spacing: UIConstants.Spacing.sm) {
                HStack {
                    Text("🔐")
                    Text("Posizione corretta: \(guess.correctPosition)")
                        .cardTextStyle()
                        .foregroundColor(ColorTokens.Accent.success)
                }
                
                HStack {
                    Text("🕵️")
                    Text("Posizione sbagliata: \(guess.correctColor)")
                        .cardTextStyle()
                        .foregroundColor(ColorTokens.Accent.warning)
                }
            }
        }
        .padding(UIConstants.Spacing.md)
        .background(ColorTokens.Background.secondary)
        .clipShape(RoundedRectangle(cornerRadius: UIConstants.CornerRadius.large))
        .overlay(
            RoundedRectangle(cornerRadius: UIConstants.CornerRadius.large)
                .stroke(ColorTokens.Accent.primary, lineWidth: UIConstants.Border.medium)
        )
    }
}

#Preview {
    let sampleGuess = Guess(
        colors: [.red, .blue, .green, .yellow, .purple],
        correctPosition: 2,
        correctColor: 1,
        attemptNumber: 1
    )
    GuessCardView(guess: sampleGuess)
        .padding()
        .background(ColorTokens.Background.primary)
}
