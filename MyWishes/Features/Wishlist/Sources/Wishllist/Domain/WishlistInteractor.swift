//
//  WishlistInteractor.swift
//  Wishlist
//
//  Created by Ильгам Ахматдинов on 03.05.2026.
//

import Foundation

extension Wishlist {
    protocol InteractorProtocol: Sendable {
        func loadProfile() async throws -> ProfileCard.Model
        func loadEvents() async throws -> [Event.Model]
    }
    
    final class Interactor: InteractorProtocol {
        
        private let repository: RepositoryProtocol
        
        init(repository: RepositoryProtocol) {
            self.repository = repository
        }
        
        func loadProfile() async throws -> ProfileCard.Model {
            try await repository.loadProfile()
        }
        
        func loadEvents() async throws -> [Event.Model] {
            try await repository.loadEvents()
        }
    }
}

extension Wishlist {
    #if DEBUG
    final class MockInteractor: InteractorProtocol {
     
        func loadProfile() async throws -> Wishlist.ProfileCard.Model {
            Wishlist.ProfileCard.Model.mock()
        }
        
        func loadEvents() async throws -> [Wishlist.Event.Model] {
            Wishlist.Event.Model.mockEvents()
        }
    }
    #endif
}
