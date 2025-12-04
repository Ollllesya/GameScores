//
//  ShimmeringModifier.swift
//  GameScores
//
//  Created by Olesia Skydan on 04.12.2025.
//

import Foundation
import SwiftUI

struct ShimmeringModifier: ViewModifier {
    @State private var phase: CGFloat = 0

    func body(content: Content) -> some View {
        content
            .modifier(AnimatedMask(phase: phase))
            .onAppear {
                withAnimation(
                    .linear(duration: 2)
                        .repeatForever(autoreverses: false)
                ) {
                    phase = 1
                }
            }
    }
}
