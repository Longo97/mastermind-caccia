//
//  GameModel.swift
//  mastermind-caccia
//
//  Created by Marco Longobardi on 01/04/26.
//

import Foundation

struct GameModel {
    var secretCode: [GameColor] = []
    
    mutating func generateSecretCode() {
        secretCode = (0..<5).map { _ in GameColor.allCases.randomElement()! }
    }
    
    func calculateFeedback(guess: [GameColor]) -> (correctPosition: Int, correctColor: Int) {
        var correctPos = 0
        var correctCol = 0
        var secretUsed = Array(repeating: false, count: 5)
        var guessUsed = Array(repeating: false, count: 5)
        
        for i in 0..<5 {
            if guess[i] == secretCode[i] {
                correctPos += 1
                secretUsed[i] = true
                guessUsed[i] = true
            }
        }
        
        for i in 0..<5 {
            if guessUsed[i] { continue }
            for j in 0..<5 {
                if !secretUsed[j] && guess[i] == secretCode[j] {
                    correctCol += 1
                    secretUsed[j] = true
                    break
                }
            }
        }
        
        return (correctPos, correctCol)
    }
}
