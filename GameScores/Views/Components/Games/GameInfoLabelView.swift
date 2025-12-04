//
//  GameInfoLabelView.swift
//  GameScores
//
//  Created by Olesia Skydan on 03.12.2025.
//

import Foundation
import SwiftUI

struct GameInfoLabelView: View {
    let text: String
    let color: Color
    let style: GameInfoLabelStyle
    let isLoading: Bool
    
    var body: some View {
        Text(text)
            .font(.system(size: style.fontSize, weight: style.fontWeight))
            .foregroundColor(color)
            .lineLimit(1)
            .skeleton(isLoading: isLoading)
    }
}
