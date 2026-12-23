struct Card: Decodable, Equatable {
    let id: String
    let name: String
    let issuer: Issuer
    let benefits: [Benefit]

    struct Issuer: Decodable, Equatable {
        let id: String
        let name: String
    }

    struct Benefit: Decodable, Equatable {
        let id: String
        let category: String
        let title: String
        let eligibleMerchants: [String]?
        let conditions: String?
        let sourceURL: String
        let verifiedOn: String
    }
}
