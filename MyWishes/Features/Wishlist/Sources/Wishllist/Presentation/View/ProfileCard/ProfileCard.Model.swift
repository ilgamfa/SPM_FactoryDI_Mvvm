//
//  File.swift
//  Wishlist
//
//  Created by Ильгам Ахматдинов on 06.05.2026.
//

import Foundation

extension Wishlist.ProfileCard {
    
    struct Model {
        let name: String
        let statusText: String
        let image: String
    }
}

extension Wishlist.ProfileCard.Model {
    static func mock() -> Self {
        .init(
            name: "Ilgam",
            statusText: "I love SwiftUI",
            image: "qrcode"
        )
    }
}
