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
        GeometryReader { geometry in
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Image(.cardyLogo)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 92, height: 24)
                        .accessibilityLabel("cardy")
                        .frame(maxWidth: .infinity)
                        .padding(.top, 20)
                        .padding(.bottom, 16)

                    Text("내 카드 혜택 모아보기")
                        .typography(.caption3)
                        .foregroundStyle(CardyColor.Text.secondary)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(CardyColor.Background.muted, in: RoundedRectangle(cornerRadius: 6))

                    Text("내 카드 혜택,\n외우지 말고 꺼내 봐요")
                        .typography(.title1)
                        .foregroundStyle(CardyColor.Text.primary)
                        .accessibilityAddTraits(.isHeader)

                    Text("카드만 고르면 할인과 월 한도가 보여요\n로그인도 카드 번호도 필요 없어요")
                        .typography(.body3)
                        .foregroundStyle(CardyColor.Text.secondary)

                    RoundedRectangle(cornerRadius: 12)
                        .fill(CardyColor.Background.muted)
                        .overlay {
                            RoundedRectangle(cornerRadius: 12)
                                .strokeBorder(CardyColor.Border.default, lineWidth: 1)
                        }
                        .overlay(alignment: .topLeading) {
                            Text("내 카드와 업종별 혜택 목록")
                                .typography(.caption2)
                                .foregroundStyle(CardyColor.Text.secondary)
                                .padding(15)
                        }
                        .frame(minHeight: 160, maxHeight: .infinity)
                }
                .frame(maxWidth: .infinity, minHeight: max(0, geometry.size.height - 26), alignment: .topLeading)
                .padding(.horizontal, 26)
                .padding(.vertical, 13)
            }
        }
        .safeAreaInset(edge: .bottom, spacing: 0) {
            VStack(spacing: 14) {
                HStack(spacing: 0) {
                    Text("시작하면 ")
                        .typography(.caption3)
                    LegalTextLink(page: .terms, onOpen: onOpenLegalPage)
                    Text("에 동의하게 돼요")
                        .typography(.caption3)
                }
                .foregroundStyle(CardyColor.Text.secondary)

                CTAButton("내 카드 추가하기", action: onAddCard)
            }
            .padding(.horizontal, 20)
            .padding(.top, 8)
            .background(CardyColor.Background.default)
        }
        .background(CardyColor.Background.default.ignoresSafeArea())
        .toolbar(.hidden, for: .navigationBar)
    }
}
