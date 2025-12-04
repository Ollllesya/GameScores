//
//  AppConstants.swift
//  GameScores
//
//  Created by Olesia Skydan on 03.12.2025.
//

import Foundation

enum AppConstants {
    enum Logo {
        static let logoWidth: CGFloat  = 52.9
        static let logoHeight: CGFloat = 52.2
    }
    
    enum TeamLine {
        static let centerMinWidth: CGFloat = 10
        static let centerHorizontalPadding: CGFloat = 16
        static let centerWidth: CGFloat = 65
        static let centerHeight: CGFloat = 40
    }
    
    enum GameCell {
        static let cornerRadius: CGFloat = 20
        static let height: CGFloat = 69
        static let horizontalPadding: CGFloat = 15
        static let verticalPadding: CGFloat = 8
        static let contentSpacing: CGFloat = 4
        static let logoRowSpacing: CGFloat = 0
        static let logoWidth: CGFloat = 35
        static let logoHeight: CGFloat = 35
        static let horizontalContentInset: CGFloat = 50
        static let shadowOpacity: CGFloat = 0.25
        static let shadowRadius: CGFloat = 4
        static let shadowOffsetX: CGFloat = 0
        static let shadowOffsetY: CGFloat = 8
        static let fontSizeOfArenaLabel: CGFloat = 12
        static let fontSizeOfDateLabel: CGFloat = 10
    }
    
    enum GamesList {
        static let itemSpacing: CGFloat = 35
        static let horizontalPadding: CGFloat = 15
        static let topPadding: CGFloat = 25
        static let bottomPadding: CGFloat = 32
        static let mainTextFontSize: CGFloat = 24
    }
    
    enum Schedule {
        static let segmentHeight: CGFloat = 33
        static let titleTopPadding: CGFloat = 24
        static let segmentTopPadding: CGFloat = 25
        static let listTopPadding: CGFloat = 30
        static let horizontalPadding: CGFloat = 15
    }
}
