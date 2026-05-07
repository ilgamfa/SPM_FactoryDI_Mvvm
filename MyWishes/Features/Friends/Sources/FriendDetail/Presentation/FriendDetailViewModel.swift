//
//  File.swift
//  Friends
//
//  Created by Ильгам Ахматдинов on 16.04.2026.
//

import Foundation

extension FriendDetail {
    
    @MainActor
    @Observable
    final class ViewModel {
        
        deinit {
            print("View model deinit")
        }
        
        enum State {
            case idle
            case loading
            case success
            case error
        }
        
        var state: State = .idle
        let name: String
        
        init(name: String) {
            self.name = name
        }
        
        func loadFriendDetails() async {
            guard state == .idle else { return }
            
            state = .loading
            do {
                try await Task.sleep(for: .seconds(1))
                state = .success
            } catch {
                state = .error
            }
        }
        
        func defaultState() {
            state = .idle
        }
    }
}
