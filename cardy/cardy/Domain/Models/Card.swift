//
//  Card.swift
//  cardy
//
//  Created by Seoyoung Lee on 12/23/26.
//

struct Card: Decodable, Hashable {
    let id: String
    let name: String
    let issuer: Issuer
    let issuerSearchNames: [String]?
    let type: String?
    let baseline: String?
    let limitBasis: String?
    let summary: String?
    let benefits: [Benefit]
    let notice: String?

    struct Issuer: Decodable, Hashable {
        let id: String
        let name: String
    }

    struct Benefit: Decodable, Hashable {
        let id: String
        let category: String
        let title: String
        let eligibleMerchants: [String]?
        let conditions: String?
        let sourceURL: String
        let verifiedOn: String
        var display: BenefitDisplay?
    }

    struct BenefitDisplay: Decodable, Hashable {
        let kind: String
        let name: String
        let value: String
        let description: String?
        let limit: String?
    }
}
