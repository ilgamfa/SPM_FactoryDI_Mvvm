//
//  File.swift
//  Wishlist
//
//  Created by Ilgamfa on 09.05.2026.
//

import Foundation

extension Wishlist.Wish {
    enum Style {
        case compact
        case expanded
    }
    
    struct Model: Identifiable {
        let id: String
        let style: Style
        let title: String
        let price: Int
        let currencyCode: String
        let image: String
    }
}


extension Wishlist.Wish.Model {
    static func mockWish() -> Self {
        .init(
            id: "1",
            style: .expanded,
            title: "Mercedes Gelendwagen G63 AMG",
            price: 120000567,
            currencyCode: "USD",
            image: "qrcode"
        )
    }
    
    static func mockWishes() -> [Self] {
        [
            .init(
                id: "1",
                style: .expanded,
                title: "Gelendwagen",
                price: 120000,
                currencyCode: "USD",
                image: "qrcode"
            ),
            .init(
                id: "1",
                style: .compact,
                title: "Gelendwagen",
                price: 120000,
                currencyCode: "USD",
                image: "qrcode"
            ),
            .init(
                id: "1",
                style: .compact,
                title: "Gelendwagen",
                price: 120000,
                currencyCode: "USD",
                image: "qrcode"
            ),
            .init(
                id: "1",
                style: .expanded,
                title: "Gelendwagen",
                price: 120000,
                currencyCode: "USD",
                image: "qrcode"
            )
        ]
    }
}
