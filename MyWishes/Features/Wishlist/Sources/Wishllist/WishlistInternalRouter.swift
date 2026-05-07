//
//  File.swift
//  Wishlist
//
//  Created by Ильгам Ахматдинов on 05.05.2026.
//

import Foundation
import FactoryKit
import Navigation
import SwiftUI

extension Wishlist {
    
    enum InternalRoute: Hashable {
        case wishDetail
    }
    
    @MainActor
    protocol InternalRoutingProtocol: Sendable {
        func navigate(to route: InternalRoute)
    }
    
    final class InternalRouter: InternalRoutingProtocol {
        private let navigateTo: (InternalRoute) -> Void

        init(
            navigateTo: @escaping (InternalRoute) -> Void
        ) {
            self.navigateTo = navigateTo
        }

        func navigate(to route: InternalRoute) {
            navigateTo(route)
        }
    }
    
    /// Этот компонент превращает маршрут (данные) в конкретную View.
    @MainActor
    enum ViewFactory {
        @ViewBuilder
        static func view(for route: InternalRoute) -> some View {
            switch route {
            case .wishDetail:
                WishDetail.Assembly.buildView()
            }
        }
    }
}

extension Wishlist {
#if DEBUG
    final class MockWishlistRouter: Wishlist.InternalRoutingProtocol {
        func navigate(to route: Wishlist.InternalRoute) {
            print("Preview: Navigating to \(route)")
        }
        func pop() { }
    }
#endif
}
