//
//  GameColor.swift
//  mastermind-caccia
//
//  Created by Marco Longobardi on 01/04/26.
//

import SwiftUI

enum GameColor: String, CaseIterable {
    case red = "GameColorRed"
    case blue = "GameColorBlue"
    case green = "GameColorGreen"
    case yellow = "GameColorYellow"
    case purple = "GameColorPurple"
    case orange = "GameColorOrange"
    case pink = "GameColorPink"
    
    var swiftUIColor: Color {
        Color(self.rawValue)
    }
}
