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
            style: .compact,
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
                style: .compact,
                title: "Gelendwagen",
                price: 120000,
                currencyCode: "USD",
                image: "qrcode"
            ),
            .init(
                id: "2",
                style: .compact,
                title: "Wrangler",
                price: 120000,
                currencyCode: "USD",
                image: "square.and.arrow.up.badge.clock"
            ),
            .init(
                id: "3",
                style: .compact,
                title: "A6 allroad",
                price: 120000,
                currencyCode: "USD",
                image: "lasso.badge.sparkles"
            ),
            .init(
                id: "4",
                style: .compact,
                title: "Mini",
                price: 120000,
                currencyCode: "USD",
                image: "folder.fill"
            ),
            .init(
                id: "5",
                style: .compact,
                title: "Gelendwagen",
                price: 120000,
                currencyCode: "USD",
                image: "qrcode"
            ),
            .init(
                id: "6",
                style: .compact,
                title: "Wrangler",
                price: 120000,
                currencyCode: "USD",
                image: "square.and.arrow.up.badge.clock"
            ),
            .init(
                id: "7",
                style: .compact,
                title: "A6 allroad",
                price: 120000,
                currencyCode: "USD",
                image: "lasso.badge.sparkles"
            ),
            .init(
                id: "8",
                style: .compact,
                title: "Mini",
                price: 120000,
                currencyCode: "USD",
                image: "folder.fill"
            )

        ]
    }
}
