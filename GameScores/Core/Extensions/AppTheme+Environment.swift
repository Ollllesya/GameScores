//
//  AppTheme+Environment.swift
//  GameScores
//
//  Created by Olesia Skydan on 03.12.2025.
//

import SwiftUI
import Foundation

private struct AppThemeKey: EnvironmentKey {
    static let defaultValue: AppTheme = .default
}

extension EnvironmentValues {
    var appTheme: AppTheme {
        get { self[AppThemeKey.self] }
        set { self[AppThemeKey.self] = newValue }
    }
}
