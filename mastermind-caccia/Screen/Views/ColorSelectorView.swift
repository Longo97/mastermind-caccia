//
//  ColorSelectorView.swift
//  mastermind-caccia
//
//  Created by Marco Longobardi on 01/04/26.
//

import SwiftUI

struct ColorSelectorView: View {
    @Binding var currentGuess: [GameColor?]
    
    var body: some View {
        HStack(spacing: UIConstants.ComponentSize.colorBoxGap) {
            ForEach(0..<5, id: \.self) { index in
                ColorBoxView(
                    color: currentGuess[index],
                    onTap: {
                        withAnimation(.easeInOut(duration: UIConstants.Animation.defaultDuration)) {
                            let current = currentGuess[index]
                            let colors = GameColor.allCases
                            let nextIndex = (colors.firstIndex(of: current ?? .red) ?? -1) + 1
                            currentGuess[index] = colors[nextIndex % colors.count]
                        }
                    }
                )
            }
        }
        .frame(height: UIConstants.ComponentSize.colorBoxHeight)
    }
}

#Preview {
    ColorSelectorView(currentGuess: .constant([.red, nil, .blue, nil, nil]))
        .padding()
        .background(ColorTokens.Background.primary)
}
