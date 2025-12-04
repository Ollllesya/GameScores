//
//  ScheduleContentView.swift
//  GameScores
//
//  Created by Olesia Skydan on 03.12.2025.
//

import SwiftUI

struct ScheduleContentView: View {
    
    let state: ScreenState
    let futureGames: [GameRowViewData]
    let finalGames: [GameRowViewData]
    let selectedTab: ScheduleTab
    let onRefresh: () async -> Void
    
    @Environment(\.appTheme) private var theme
    
    private var gamesForTab: [GameRowViewData] {
        switch selectedTab {
        case .future:
            return futureGames
        case .final:
            return finalGames
        }
    }
    
    var body: some View {
        switch state {
        case .loading:
            GamesListView(
                games: .skeleton,
                isLoading: true,
                onRefresh: onRefresh
            )
        case .error:
            VStack(spacing: 8) {
                Text(AppStrings.ScreenStateStrings.errorOccurred)
                    .foregroundColor(.red)
                
                Button(AppStrings.ScreenStateStrings.retryButtonTitle) {
                    Task {
                        await onRefresh()
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(theme.colors.tabInactiveNavy)
                .foregroundColor(.white)
                .cornerRadius(8)
            }
            .padding(.top, 40)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            
        case .empty:
            Text(AppStrings.ScreenStateStrings.dataIsEmpty)
                .foregroundColor(theme.colors.textSecondary)
            
        case .loaded:
            if gamesForTab.isEmpty {
                Text(AppStrings.ScreenStateStrings.dataIsEmpty)
                    .foregroundColor(theme.colors.textSecondary)
            } else {
                GamesListView(
                    games: gamesForTab,
                    isLoading: false,
                    onRefresh: onRefresh
                )
            }
        }
    }
}
