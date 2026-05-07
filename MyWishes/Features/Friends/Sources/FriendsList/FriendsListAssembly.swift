// The Swift Programming Language
// https://docs.swift.org/swift-book

import SwiftUI
import FactoryKit

public enum FriendsList {}

extension FriendsList {
    
    @MainActor
    public enum Assembly {
        public static func buildView() -> some View {
            @Injected(\.appRouter) var appRouter
            let interactor = Interactor(repository: Repository())
            
            let internalRouter = InternalRouter(navigateTo: { route in
                appRouter.friendsPath.append(route)
            })
            
            return Screen(viewModel: ViewModel(interactor: interactor, router: internalRouter))
        }
    }
}
