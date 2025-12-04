//
//  GameListView.swift
//  GameScores
//
//  Created by Olesia Skydan on 03.12.2025.
//

import SwiftUI

struct GamesListView: View {
    let games: [GameRowViewData]
    let isLoading: Bool
    let onRefresh: () async -> Void
    
    var body: some View {
        ScrollView {
            LazyVStack(
                alignment: .center,
                spacing: AppConstants.GamesList.itemSpacing
            ) {
                ForEach(games) { game in
                    GameCellView(game: game, isLoading: isLoading)
                        .padding(.top, AppConstants.Schedule.listTopPadding)
                }
            }
            .padding(.horizontal, AppConstants.GamesList.horizontalPadding)
            .padding(.bottom, AppConstants.GamesList.bottomPadding)
        }
        .scrollIndicators(.hidden)
        .refreshable {
            await onRefresh()
        }
    }
}
