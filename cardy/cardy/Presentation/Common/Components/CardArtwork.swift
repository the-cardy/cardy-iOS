//
//  CardArtwork.swift
//  cardy
//
//  Created by 김세령 on 12/25/26.
//

import SwiftUI

struct CardArtwork: View {
    enum Orientation {
        case landscape
        case portrait

        var aspectRatio: CGFloat {
            switch self {
            case .landscape: 180.0 / 114.0
            case .portrait: 36.0 / 57.0
            }
        }

        var cornerRadius: CGFloat {
            switch self {
            case .landscape: 10
            case .portrait: 5
            }
        }
    }

    let card: Card
    let orientation: Orientation

    var body: some View {
        Group {
            if let artwork {
                Image(artwork)
                    .resizable()
                    .scaledToFit()
            } else {
                RoundedRectangle(cornerRadius: orientation.cornerRadius)
                    .fill(CardyColor.Background.brand)
                    .aspectRatio(orientation.aspectRatio, contentMode: .fit)
                    .overlay {
                        Text(card.issuer.name)
                            .typography(.caption3)
                            .foregroundStyle(CardyColor.Text.inverse)
                            .lineLimit(1)
                            .minimumScaleFactor(0.5)
                            .padding(.horizontal, 3)
                    }
            }
        }
        .accessibilityHidden(true)
    }

    private var artwork: ImageResource? {
        switch (card.id, orientation) {
        case ("SH-001", .landscape): .mrLifeLandscape
        case ("SH-001", .portrait): .mrLifePortrait
        case ("WR-001", .landscape): .shoppingPlusLandscape
        case ("WR-001", .portrait): .shoppingPlusPortrait
        case ("KB-001", .landscape): .nori2Landscape
        case ("KB-001", .portrait): .nori2Portrait
        case ("SH-002", .landscape): .solTravelLandscape
        case ("SH-002", .portrait): .solTravelPortrait
        default: nil
        }
    }
}
