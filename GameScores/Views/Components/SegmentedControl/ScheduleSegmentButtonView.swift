//
//  ScheduleSegmentButton.swift
//  GameScores
//
//  Created by Olesia Skydan on 03.12.2025.
//

import SwiftUI

struct ScheduleSegmentButtonView: View {
    let title: String
    let isSelected: Bool
    let colors: AppColorPalette
    let action: () -> Void
    
    var body: some View {
        Button(action: {
            action()
        }) {
            Text(title)
                .font(.system(size: 14, weight: .regular))
                .lineLimit(1)
                .multilineTextAlignment(.center)
                .foregroundColor(isSelected ? colors.tabText : colors.tabTextInactive)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 6)
        }
        .background(
            Rectangle()
                .fill(isSelected ? colors.tabActiveRed : colors.tabInactiveNavy)
        )
        .buttonStyle(.plain)
    }
}
