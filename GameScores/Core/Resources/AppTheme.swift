//
//  AppTheme.swift
//  GameScores
//
//  Created by Olesia Skydan on 03.12.2025.
//

import SwiftUI

struct AppColorPalette {

    let rinkBackground: Color
    let screenBackground: Color
    let cardShadow: Color

    let tabActiveRed: Color
    let tabInactiveNavy: Color
    let tabOutline: Color
    let tabText: Color
    let tabTextInactive: Color

    let textPrimary: Color
    let textGamePrimary: Color
    let textSecondary: Color
}

struct AppTheme {
    let colors: AppColorPalette
}

extension AppTheme {
    static let `default` = AppTheme(
        colors: AppColorPalette(
            rinkBackground: Color("Game/RinkBackground"),
            screenBackground: Color("Game/ScreenBackground"),
            cardShadow: Color("Game/CardShadow"),
            tabActiveRed: Color("Game/TabActiveRed"),
            tabInactiveNavy: Color("Game/TabInactiveNavy"),
            tabOutline: Color("Game/TabOutline"),
            tabText: Color("Game/TabText"),
            tabTextInactive: Color("Game/TabTextInactive"),
            textPrimary: Color("Game/TextGamePrimary"),
            textGamePrimary: Color("Game/TextPrimary"),
            textSecondary: Color("Game/TextSecondary")
        ),
    )
}

