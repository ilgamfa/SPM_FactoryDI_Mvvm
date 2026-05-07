//
//  File.swift
//  Wishlist
//
//  Created by Ильгам Ахматдинов on 06.05.2026.
//

import Foundation

extension Wishlist.Event {
    struct Model: Identifiable {
        let id: String
        let title: String
    }
}

extension Wishlist.Event.Model {
    static func mockEvents() -> [Self] {
        [
            Wishlist.Event.Model(id: "1", title: "First"),
            Wishlist.Event.Model(id: "2", title: "Second long title"),
            Wishlist.Event.Model(id: "3", title: "Third short"),
            Wishlist.Event.Model(id: "4", title: "Fourth")
        ]
    }
}
