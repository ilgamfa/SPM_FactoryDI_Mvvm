//
//  File.swift
//  Friends
//
//  Created by Ильгам Ахматдинов on 04.04.2026.
//

import Foundation

extension FriendsList {
    struct FriendModel {
        let name: String
        let age: Int
    }
}

extension FriendsList.FriendModel {
    init(from dto: FriendsList.DTO) {
        self.name = dto.name
        self.age = dto.age
    }
}
