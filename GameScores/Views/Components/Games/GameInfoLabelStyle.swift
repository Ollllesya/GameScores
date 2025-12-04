//
//  GameInfoLabelStyle.swift
//  GameScores
//
//  Created by Olesia Skydan on 03.12.2025.
//

import Foundation
import SwiftUI

enum GameInfoLabelStyle {
    case date
    case arena
    
    var fontSize: CGFloat {
        switch self {
        case .date:
            return AppConstants.GameCell.fontSizeOfDateLabel
        case .arena:
            return AppConstants.GameCell.fontSizeOfArenaLabel
        }
    }
    
    var fontWeight: Font.Weight {
        switch self {
        case .date:
            return .regular
        case .arena:
            return .regular
        }
    }
}
