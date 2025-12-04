//
//  ScheduleTabBar.swift
//  GameScores
//
//  Created by Olesia Skydan on 03.12.2025.
//

import SwiftUI

struct ScheduleSegmentedControlView: View {
    @Binding var selectedTab: ScheduleTab
    
    private let theme = AppTheme.default
    
    var body: some View {
        let colors = theme.colors
        
        ZStack {
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(colors.tabInactiveNavy)
            
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(colors.tabInactiveNavy, lineWidth: 1)
            
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .stroke(colors.tabOutline, lineWidth: 1)
                .padding(2)
            
            HStack(spacing: 0) {
                ScheduleSegmentButtonView(
                    title: ScheduleTab.future.title,
                    isSelected: selectedTab == .future,
                    colors: colors
                ) {
                    selectedTab = .future
                }
                
                ScheduleSegmentButtonView(
                    title: ScheduleTab.final.title,
                    isSelected: selectedTab == .final,
                    colors: colors
                ) {
                    selectedTab = .final
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
            .padding(2)
        }
        .frame(width: 346, height: 33)
        .shadow(color: colors.cardShadow, radius: 6, x: 0, y: 3)
    }
}
