//
//  File.swift
//  Friends
//
//  Created by Ильгам Ахматдинов on 08.04.2026.
//

import Foundation
import FactoryKit
import Navigation
import SwiftUI

extension FriendsList {
    
    /// 1. Внутренние маршруты модуля.
    enum InternalRoute: Hashable {
        case friendDetail(name: String)
    }

    /// 2. Универсальный протокол навигации.
    @MainActor
    protocol InternalRoutingProtocol: Sendable {
        func navigate(to route: InternalRoute)
    }

    /// 3. Реализация роутера.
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
            case .friendDetail(let name):
                FriendDetail.Assembly.buildView(name: name)
            }
        }
    }
}

extension FriendsList {
#if DEBUG
    final class MockFriendsRouter: FriendsList.InternalRoutingProtocol {
        func navigate(to route: FriendsList.InternalRoute) {
            print("Preview: Navigating to \(route)")
        }
        func pop() { }
    }
#endif
}
