//
//  OnboardingView.swift
//  cardy
//
//  Created by 김세령 on 12/24/26.
//

import SwiftUI

struct OnboardingView: View {
    let onAddCard: () -> Void
    let onOpenLegalPage: (ExternalURLHandler.LegalPage) -> Void

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                Image(.cardyLogo)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 92, height: 24)
                    .accessibilityLabel("cardy")
                    .padding(.bottom, 51)

                introduction

                OnboardingIllustration()
            }
            .frame(maxWidth: .infinity)
            .padding(.top, 33)
        }
        .safeAreaInset(edge: .bottom, spacing: 0) {
            footer
        }
        .background(CardyColor.Background.default.ignoresSafeArea())
        .toolbar(.hidden, for: .navigationBar)
    }

    private var introduction: some View {
        VStack(spacing: 21) {
            Text("내 카드 혜택,\n외우지 말고 꺼내 봐요")
                .typography(.display)
                .foregroundStyle(CardyColor.Text.primary)
                .accessibilityAddTraits(.isHeader)

            Text("카드만 고르면 할인과 월 한도가 보여요\n로그인도 카드 번호도 필요 없어요")
                .typography(.body1)
                .foregroundStyle(CardyColor.Text.secondary)
        }
        .multilineTextAlignment(.center)
        .padding(.horizontal, 12)
    }

    private var footer: some View {
        VStack(spacing: 16) {
            HStack(spacing: 0) {
                Text("시작하면 ")
                    .typography(.caption1)
                LegalTextLink(
                    page: .terms,
                    onOpen: onOpenLegalPage,
                    textStyle: .caption1,
                    textColor: CardyColor.Text.tertiary
                )
                Text("에 동의하게 돼요")
                    .typography(.caption1)
            }
            .multilineTextAlignment(.center)
            .foregroundStyle(CardyColor.Text.tertiary)

            CTAButton("내 카드 추가하기", action: onAddCard)
        }
        .padding(.horizontal, 20)
        .padding(.top, 8)
        .background(CardyColor.Background.default)
    }
}
