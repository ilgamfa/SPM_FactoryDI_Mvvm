// The Swift Programming Language
// https://docs.swift.org/swift-book

import SwiftUI
import FactoryKit
import Navigation

public enum Wishlist {}

extension Wishlist {
    
    @MainActor
    public enum Assembly {
        public static func buildView() -> some View {
            
            @Injected(\.appRouter) var appRouter
            
            let internalRouter = InternalRouter(navigateTo: { route in
                appRouter.wishlistPath.append(route)
            })
            
            let interactor = Interactor(repository: Repository())
            return Screen(viewModel: ViewModel(interactor: interactor, router: internalRouter))
        }
    }
}
