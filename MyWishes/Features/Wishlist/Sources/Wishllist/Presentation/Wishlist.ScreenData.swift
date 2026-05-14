//
//  File.swift
//  Wishlist
//
//  Created by Ильгам Ахматдинов on 05.05.2026.
//

import Foundation

extension Wishlist {
    struct ScreenData {
        let profileCard: ProfileCard.Model
        let events: [Event.Model]
        let wishes: [Wish.Model]
    }
}
