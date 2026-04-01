//
//  ContentView.swift
//  mastermind-caccia
//
//  Created by Marco Longobardi on 01/04/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject var viewModel = GameViewModel()
    
    var body: some View {
        ZStack {
            // Background
            ColorTokens.Background.primary
                .ignoresSafeArea()
            
            // Content
            VStack(spacing: UIConstants.Layout.modalPadding) {
                // Header
                HeaderView()
                    .padding(.top, UIConstants.Layout.headerTopPadding)
                    .padding(.bottom, UIConstants.Layout.headerBottomPadding)
                
                // Game Board
                VStack(spacing: UIConstants.Spacing.xl) {
                    // Color Selector
                    ColorSelectorView(currentGuess: $viewModel.currentGuess)
                    
                    // Submit Button
                    Button(action: viewModel.submitGuess) {
                        HStack {
                            Image(systemName: "lock.open.fill")
                            Text("Sblocca")
                                .font(.system(size: UIConstants.FontSize.headline, weight: .bold))
                        }
                    }
                    .primaryButtonStyle()
                }
                .defaultContentPadding()
                
                Spacer()
                
                // Guess History
                VStack(alignment: .leading, spacing: UIConstants.Spacing.lg) {
                    HStack {
                        Text("Tentativi: \(viewModel.attempts)/\(viewModel.maxAttempts)")
                            .font(.system(size: UIConstants.FontSize.headline, weight: .semibold))
                            .foregroundColor(ColorTokens.Text.secondary)
                        Spacer()
                    }
                    .defaultContentPadding()
                    
                    GuessHistoryView(guesses: viewModel.guessHistory)
                }
                .frame(maxHeight: UIConstants.ComponentSize.historyMaxHeight)
                .padding(.bottom, UIConstants.Layout.contentBottomPadding)
            }
            
            // End Screen Overlay
            if viewModel.gameState == .won {
                SuccessView(onRestart: viewModel.startNewGame)
                    .transition(.scale.combined(with: .opacity))
            } else if viewModel.gameState == .lost {
                GameOverView(onRestart: viewModel.startNewGame)
                    .transition(.scale.combined(with: .opacity))
            }
        }
    }
}

struct HeaderView: View {
    var body: some View {
        VStack(spacing: UIConstants.Spacing.md) {
            HStack {
                Text("🔐")
                    .font(.system(size: UIConstants.FontSize.headerEmoji))
                Text("Accesso Sistema Segreto")
                    .headerTextStyle()
                Spacer()
            }
            
            HStack {
                Text("🕵️ Decifra la sequenza segreta prima che il sistema ti blocchi!")
                    .subheaderTextStyle()
                Spacer()
            }
        }
        .defaultContentPadding()
    }
}

#Preview {
    ContentView()
}

