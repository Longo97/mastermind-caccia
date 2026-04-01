//
//  SuccessView.swift
//  mastermind-caccia
//
//  Created by Marco Longobardi on 01/04/26.
//

import SwiftUI

struct SuccessView: View {
    let onRestart: () -> Void
    
    var body: some View {
        ZStack {
            ColorTokens.Background.primary.opacity(ColorTokens.Opacity.heavy)
                .ignoresSafeArea()
            
            VStack(spacing: UIConstants.Spacing.xl) {
                Text("✅")
                    .font(.system(size: UIConstants.FontSize.headerEmoji))
                
                VStack(spacing: UIConstants.Spacing.lg) {
                    Text("Codice Corretto!")
                        .font(.system(size: UIConstants.FontSize.title, weight: .bold))
                        .foregroundColor(ColorTokens.Accent.success)
                    
                    Text("Accesso autorizzato al sistema.")
                        .subheaderTextStyle()
                    
                    Text("La chiave è: GATTO")
                        .font(.system(size: UIConstants.FontSize.headline, weight: .bold))
                        .foregroundColor(ColorTokens.Accent.primary)
                }
                
                Button(action: onRestart) {
                    Text("Ricomincia")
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
    SuccessView(onRestart: {})
}
