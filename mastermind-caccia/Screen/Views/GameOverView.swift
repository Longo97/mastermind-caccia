//
//  GameOverView.swift
//  mastermind-caccia
//
//  Created by Marco Longobardi on 01/04/26.
//

import SwiftUI

struct GameOverView: View {
    let onRestart: () -> Void
    
    var body: some View {
        ZStack {
            ColorTokens.Background.primary.opacity(ColorTokens.Opacity.heavy)
                .ignoresSafeArea()
            
            VStack(spacing: UIConstants.Spacing.xl) {
                Text("❌")
                    .font(.system(size: UIConstants.FontSize.headerEmoji))
                
                VStack(spacing: UIConstants.Spacing.lg) {
                    Text("Accesso Negato")
                        .font(.system(size: UIConstants.FontSize.title, weight: .bold))
                        .foregroundColor(ColorTokens.Accent.error)
                    
                    Text("Stai per essere disconnesso...")
                        .subheaderTextStyle()
                }
                
                Button(action: onRestart) {
                    Text("Riprova")
                        .font(.system(size: UIConstants.FontSize.headline, weight: .bold))
                }
                .secondaryButtonStyle()
            }
            .modalPadding()
            .background(ColorTokens.Background.secondary)
            .extraLargeCornerRadius()
            .padding(UIConstants.Spacing.xxl)
        }
    }
}

#Preview {
    GameOverView(onRestart: {})
}
