//
//  GuessHistoryView.swift
//  mastermind-caccia
//
//  Created by Marco Longobardi on 01/04/26.
//

import SwiftUI

struct GuessHistoryView: View {
    let guesses: [Guess]
    
    var body: some View {
        ScrollView {
            LazyVGrid(
                columns: [
                    GridItem(.flexible()),
                    GridItem(.flexible()),
                    GridItem(.flexible())
                ],
                spacing: UIConstants.Spacing.lg
            ) {
                ForEach(guesses.reversed(), id: \.attemptNumber) { guess in
                    GuessCardView(guess: guess)
                }
            }
            .defaultContentPadding()
        }
    }
}

#Preview {
    let sampleGuess = Guess(
        colors: [.red, .blue, .green, .yellow, .purple],
        correctPosition: 2,
        correctColor: 1,
        attemptNumber: 1
    )
    GuessHistoryView(guesses: [sampleGuess])
        .background(ColorTokens.Background.primary)
}
