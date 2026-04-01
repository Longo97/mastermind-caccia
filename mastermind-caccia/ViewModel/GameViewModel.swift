//
//  GameViewModel.swift
//  mastermind-caccia
//
//  Created by Marco Longobardi on 01/04/26.
//

import Foundation
import Combine

@MainActor
class GameViewModel: ObservableObject {
    @Published var gameModel = GameModel()
    @Published var currentGuess: [GameColor?] = Array(repeating: nil, count: 5)
    @Published var guessHistory: [Guess] = []
    @Published var attempts = 0
    @Published var gameState: GameState = .playing
    
    let maxAttempts = 10
    
    init() {
        startNewGame()
    }
    
    func startNewGame() {
        gameModel.generateSecretCode()
        currentGuess = Array(repeating: nil, count: 5)
        guessHistory = []
        attempts = 0
        gameState = .playing
    }
    
    func selectColor(at index: Int) {
        let current = currentGuess[index]
        let nextColor = nextColor(after: current)
        currentGuess[index] = nextColor
    }
    
    func submitGuess() {
        guard currentGuess.allSatisfy({ $0 != nil }) else { return }
        
        let guess = currentGuess.compactMap { $0 }
        attempts += 1
        
        let (correctPos, correctColor) = gameModel.calculateFeedback(guess: guess)
        let guessRecord = Guess(colors: guess, correctPosition: correctPos,
                                correctColor: correctColor, attemptNumber: attempts)
        guessHistory.append(guessRecord)
        
        if correctPos == 5 {
            gameState = .won
        } else if attempts >= maxAttempts {
            gameState = .lost
        } else {
            currentGuess = Array(repeating: nil, count: 5)
        }
    }
    
    private func nextColor(after current: GameColor?) -> GameColor {
        if let current = current {
            let colors = GameColor.allCases
            let index = colors.firstIndex(of: current) ?? -1
            return colors[(index + 1) % colors.count]
        }
        return .red
    }
}
