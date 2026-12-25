//
//  ExternalURLHandler.swift
//  cardy
//
//  Created by 김세령 on 12/25/26.
//

import Foundation

enum ExternalURLHandler {
    enum LegalPage: String {
        case privacyPolicy = "개인정보처리방침"
        case terms = "이용약관"

        var title: String { rawValue }

        var url: URL {
            switch self {
            case .privacyPolicy:
                URL(string: "https://jwnnoh.notion.site/cardy-e72d26d728d748519653eab338531923")!
            case .terms:
                URL(string: "https://jwnnoh.notion.site/cardy-bcf59f58ad754be6a140f35767c9d678")!
            }
        }
    }
}
