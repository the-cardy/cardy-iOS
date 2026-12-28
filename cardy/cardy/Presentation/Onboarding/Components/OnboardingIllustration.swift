//
//  OnboardingIllustration.swift
//  cardy
//
//  Created by 김세령 on 12/29/26.
//

import SwiftUI

struct OnboardingIllustration: View {
    private let designSize = CGSize(width: 375, height: 340)

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Figma exports the glow layers on white. Multiplying keeps that white from covering the copy.
                Image(.onboardingBlueGlow)
                    .resizable()
                    .frame(width: designSize.width, height: 412)
                    .offset(y: 13)
                    .blendMode(.multiply)

                Image(.onboardingSoftGlow)
                    .resizable()
                    .frame(width: designSize.width, height: 321)
                    .offset(y: -66.5)
                    .blendMode(.multiply)

                Image(.onbording)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 290, height: 254)
                    .offset(x: 0.5)
            }
            .frame(width: designSize.width, height: designSize.height)
            .scaleEffect(geometry.size.width / designSize.width)
            .position(x: geometry.size.width / 2, y: geometry.size.height / 2)
        }
        .aspectRatio(designSize, contentMode: .fit)
        .frame(maxWidth: designSize.width)
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
}
