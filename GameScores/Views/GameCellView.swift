//
//  GameCellView.swift
//  GameScores
//
//  Created by Olesia Skydan on 03.12.2025.
//

import Foundation
import SwiftUI

struct GameCellView: View {
    
    let game: GameRowViewData
    let isLoading: Bool
    @Environment(\.appTheme) private var theme
    
    var body: some View {
        ZStack {
            RoundedRectangle(
                cornerRadius: AppConstants.GameCell.cornerRadius,
                style: .continuous
            )
            .fill(theme.colors.rinkBackground)
            .shadow(
                color: theme.colors.cardShadow.opacity(AppConstants.GameCell.shadowOpacity),
                radius: AppConstants.GameCell.shadowRadius,
                x: AppConstants.GameCell.shadowOffsetX,
                y: AppConstants.GameCell.shadowOffsetY
            )
            
            VStack(spacing: AppConstants.GameCell.contentSpacing) {
                GameInfoLabelView(
                    text: game.dateText,
                    color: theme.colors.textPrimary,
                    style: .date,
                    isLoading: isLoading
                )

                ZStack {
                    HStack(spacing: AppConstants.GameCell.logoRowSpacing) {
                        TeamLogoView(url: game.homeLogoURL)
                            .skeleton(
                                RoundedRectangle(cornerRadius: 4),
                                isLoading: isLoading
                            )
                        
                        Spacer()
                        
                        TeamLogoView(url: game.awayLogoURL)
                            .skeleton(
                                RoundedRectangle(cornerRadius: 4),
                                isLoading: isLoading
                            )
                    }

                    TeamsLineView(
                        homeTeam: game.homeTeamName,
                        awayTeam: game.awayTeamName,
                        homeScore: game.homeScore,
                        awayScore: game.awayScore,
                        textColor: theme.colors.textGamePrimary,
                        isLoading: isLoading
                    )
                    .padding(.horizontal, AppConstants.GameCell.horizontalContentInset)
                }
            
                GameInfoLabelView(
                    text: game.arenaName,
                    color: theme.colors.textSecondary,
                    style: .arena,
                    isLoading: isLoading
                )
            }
            .padding(.horizontal, AppConstants.GameCell.horizontalPadding)
            .padding(.vertical, AppConstants.GameCell.verticalPadding)
        }
        .frame(
            minHeight: AppConstants.GameCell.height,
            idealHeight: AppConstants.GameCell.height,
            maxHeight: AppConstants.GameCell.height
        )
    }
}
