//
//  TeamsLineView.swift
//  GameScores
//
//  Created by Olesia Skydan on 03.12.2025.
//

import SwiftUI

struct TeamsLineView: View {
    let homeTeam: String
    let awayTeam: String
    let homeScore: Int?
    let awayScore: Int?
    let textColor: Color
    let isLoading: Bool
    
    var body: some View {
        GeometryReader { proxy in
            let totalWidth = proxy.size.width
            let sideWidth = max((totalWidth - AppConstants.TeamLine.centerWidth) / 2, 0)
            
            VStack {
                Spacer(minLength: 0)
                
                HStack(spacing: 0) {
                    Text(homeTeam)
                        .lineLimit(homeTeam.isTwoWords ? 2 : 1)
                        .multilineTextAlignment(.center)
                        .truncationMode(.tail)
                        .frame(width: sideWidth, alignment: .center)
                        .skeleton(isLoading: isLoading)
                    
                    HStack(spacing: 8) {
                        if let homeScore {
                            Text("\(homeScore)")
                        }
                        
                        Text("-")
                            .skeleton(isLoading: isLoading)
                        
                        if let awayScore {
                            Text("\(awayScore)")
                        }
                    }
                    .frame(width: AppConstants.TeamLine.centerWidth, alignment: .center)
                    
                    Text(awayTeam)
                        .lineLimit(awayTeam.isTwoWords ? 2 : 1)
                        .multilineTextAlignment(.center)
                        .truncationMode(.tail)
                        .frame(width: sideWidth, alignment: .center)
                        .skeleton(isLoading: isLoading)
                }
                .font(.system(size: 16, weight: .regular))
                .foregroundColor(textColor)
                
                Spacer(minLength: 0)
            }
        }
        .frame(height: AppConstants.TeamLine.centerHeight)
    }
}
