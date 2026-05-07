//
//  File.swift
//  Friends
//
//  Created by Ильгам Ахматдинов on 04.04.2026.
//

import Foundation
import FactoryKit

extension FriendsList {
    protocol InteractorProtocol: Sendable {
        func getFriends() async throws -> [FriendModel]
    }
    
    final class Interactor: InteractorProtocol {
        
        private let repository: RepositoryProtocol
        
        init(repository: RepositoryProtocol) {
            self.repository = repository
        }
        
        func getFriends() async throws -> [FriendModel] {
            let friends = try await repository.getFriends()
            return friends.sorted { $0.age < $1.age }
        }
    }
}

extension FriendsList {
#if DEBUG
    final class MockFriendsInteractor: InteractorProtocol {
        func getFriends() async throws -> [FriendModel] {
            // Возвращаем тестовые данные мгновенно
            return [
                FriendModel(name: "Ivan Ivanov", age: 24),
                FriendModel(name: "Marat Kazan", age: 27)
            ]
        }
    }
#endif
}
