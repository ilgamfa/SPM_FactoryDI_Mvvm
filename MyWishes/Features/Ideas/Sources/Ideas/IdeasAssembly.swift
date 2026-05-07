// The Swift Programming Language
// https://docs.swift.org/swift-book

import SwiftUI
import FactoryKit
import Navigation

public enum Ideas {}

extension Ideas {
    @MainActor
    public enum Assembly {
        public static func buildView() -> some View {

            @Injected(\.appRouter)
            var appRouter
            
            let internalRouter = InternalRouter(navigateTo: { route in
                appRouter.ideasPath.append(route)
            })
            return Screen(viewModel: ViewModel(router: internalRouter))
        }
    }
}
