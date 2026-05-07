//
//  Repository.swift
//  Wishlist
//
//  Created by Ильгам Ахматдинов on 03.05.2026.
//

import Foundation

extension Wishlist {
    protocol RepositoryProtocol: Sendable {
        func loadProfile() async throws -> ProfileCard.Model
        func loadEvents() async throws -> [Event.Model]
    }
    
    final class Repository: RepositoryProtocol {
        func loadProfile() async throws -> Wishlist.ProfileCard.Model {
            ProfileCard.Model.mock()
        }
        
        func loadEvents() async throws -> [Wishlist.Event.Model] {
            Event.Model.mockEvents()
        }
    }
}
