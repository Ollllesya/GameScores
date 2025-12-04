//
//  AnimatedMask.swift
//  GameScores
//
//  Created by Olesia Skydan on 04.12.2025.
//

import SwiftUI

struct AnimatedMask: AnimatableModifier {
    var phase: CGFloat

    var animatableData: CGFloat {
        get { phase }
        set { phase = newValue }
    }

    func body(content: Content) -> some View {
        content
            .mask(
                GradientMask(phase: phase)
                    .scaleEffect(3)
            )
    }
}
