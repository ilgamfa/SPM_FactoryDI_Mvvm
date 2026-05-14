//
//  Wishlist.ViewModel.swift
//  Wishlist
//
//  Created by Ильгам Ахматдинов on 08.04.2026.
//

import Foundation
import SwiftUI

extension Wishlist {
    
    @MainActor
    @Observable
    final class ViewModel {
        
        enum State {
            case idle
            case loading
            case success(ScreenData)
            case error(String)
        }
        
        var state: State = .idle
        var selectedEventId: String?

        private let interactor: InteractorProtocol
        private let router: InternalRoutingProtocol
        
        init(interactor: InteractorProtocol, router: InternalRoutingProtocol) {
            self.interactor = interactor
            self.router = router
        }
        
        func start() async {
            state = .loading
            
                // MARK: TODO Подход все или ничего. Можно что-то придумать, чтобы экран загрузился хотя бы частично.
            do {
                async let profileCard = interactor.loadProfile()
                async let events = interactor.loadEvents()
                async let wishes = interactor.loadWishes()
                
                let loadedEvents = try await events
                self.selectedEventId = loadedEvents.first?.id
                
                let screenData = try await ScreenData(
                    profileCard: profileCard,
                    events: events,
                    wishes: wishes
                )
                
                state = .success(screenData)
            } catch {
                state = .error(error.localizedDescription)
            }
        }
        
        func onNotificationTap() {
            router.navigate(to: .wishDetail)
        }
        
        func selectEvent(id: String) {
            self.selectedEventId = id
        }
    }
}
