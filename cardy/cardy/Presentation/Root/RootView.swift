//
//  RootView.swift
//  cardy
//
//  Created by Seoyoung Lee on 12/21/26.
//

import SwiftUI

struct RootView: View {
    let cardRepository: any CardRepository
    let registeredCardRepository: any RegisteredCardRepository

    var body: some View {
        NavigationStack {
            List {
                NavigationLink("내 카드 추가") {
                    AddCardView(viewModel: AddCardViewModel(
                        cardRepository: cardRepository,
                        registeredCardRepository: registeredCardRepository
                    ))
                }
            }
            .navigationTitle("cardy")
        }
    }
}
