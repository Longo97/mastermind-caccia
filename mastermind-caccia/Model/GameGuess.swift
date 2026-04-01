//
//  GameGuess.swift
//  mastermind-caccia
//
//  Created by Marco Longobardi on 01/04/26.
//

import Foundation

struct Guess {
    let colors: [GameColor]
    let correctPosition: Int
    let correctColor: Int
    let attemptNumber: Int
}
