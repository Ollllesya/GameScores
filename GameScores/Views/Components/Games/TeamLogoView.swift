//
//  TeamLogoView.swift
//  GameScores
//
//  Created by Olesia Skydan on 03.12.2025.
//

import SwiftUI

struct TeamLogoView: View {
    
    let url: URL?
    @StateObject private var viewModel = TeamLogoViewModel()
    
    var body: some View {
        ZStack {
            if let img = viewModel.image {
                Image(uiImage: img)
                    .resizable()
                    .scaledToFit()
            } else {
                Circle()
                    .fill(Color.gray.opacity(0.15))
                    .overlay(
                        Image(systemName: AppImages.SystemImages.sportsCourt)
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(.gray)
                    )
            }
        }
        .frame(
            width: AppConstants.Logo.logoWidth,
            height: AppConstants.Logo.logoHeight
        )
        .skeleton(
            RoundedRectangle(cornerRadius: 7),
            isLoading: viewModel.isLoading && viewModel.image == nil
        )
        .task {
            await viewModel.load(from: url)
        }
    }
}
