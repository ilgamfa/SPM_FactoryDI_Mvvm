//
//  File.swift
//  Friends
//
//  Created by Ильгам Ахматдинов on 04.04.2026.
//

import Foundation

extension FriendsList {
    protocol RepositoryProtocol: Sendable {
        func getFriends() async throws -> [FriendModel]
    }

    final class Repository: RepositoryProtocol {
        let dto = [
            DTO(name: "Ilgam", age: 26),
            DTO(name: "Elpaco", age: 24)
        ]
        
        func getFriends() async throws -> [FriendModel] {
            try await Task.sleep(for: .seconds(2))
            return dto.map { dto in
                FriendModel(from: dto)
            }
        }
    }
}
