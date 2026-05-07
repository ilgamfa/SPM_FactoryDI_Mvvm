//
//  File.swift
//  Friends
//
//  Created by Ильгам Ахматдинов on 04.04.2026.
//

import SwiftUI

extension FriendsList {

    @MainActor
    @Observable
    final class ViewModel {
        
        var state: State = .idle

        private let interactor: InteractorProtocol
        private let router: InternalRoutingProtocol
        
        init(interactor: InteractorProtocol, router: InternalRoutingProtocol) {
            self.interactor = interactor
            self.router = router
        }
        
        enum State {
            case idle
            case loading
            case success([FriendModel])
            case error(String)
        }
        
        func loadFriends() async {
            state = .loading
            
            do {
                let friends = try await interactor.getFriends()
                state = .success(friends)
            } catch {
                state = .error("Ошибка загрузки")
            }
        }
        
        func didTapFriend(name: String) {
            Task { @MainActor in
                router.navigate(to: .friendDetail(name: name))
            }
        }
    }
}
