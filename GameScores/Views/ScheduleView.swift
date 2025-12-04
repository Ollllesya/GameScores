//
//  ScheduleView.swift
//  GameScores
//
//  Created by Olesia Skydan on 03.12.2025.
//

import SwiftUI

struct ScheduleView: View {
    
    @StateObject private var viewModel = ScheduleViewModel()
    @State private var selectedTab: ScheduleTab = .future
    @Environment(\.appTheme) private var theme
    
    var body: some View {
        let colors = theme.colors
        
        VStack(spacing: 0) {
            Text(AppStrings.MainScreen.nameOfMainScreen)
                .font(.system(size: AppConstants.GamesList.mainTextFontSize, weight: .regular))
                .foregroundColor(colors.textPrimary)
                .padding(.top, AppConstants.Schedule.titleTopPadding)
            
            ScheduleSegmentedControlView(selectedTab: $selectedTab)
                .padding(.top, AppConstants.Schedule.segmentTopPadding)
            
            ScheduleContentView(
                state: viewModel.state,
                futureGames: viewModel.futureGames,
                finalGames: viewModel.finalGames,
                selectedTab: selectedTab,
                onRefresh: {
                    await viewModel.loadSchedule()
                }
            )
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding(.top, 10)
        }
        .padding(.horizontal, AppConstants.Schedule.horizontalPadding)
        .background(colors.screenBackground.ignoresSafeArea())
        .task {
            await viewModel.loadSchedule()
        }
    }
}
