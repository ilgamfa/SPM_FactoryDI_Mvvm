//
//  File.swift
//  Navigation
//
//  Created by Ильгам Ахматдинов on 08.04.2026.
//

import Foundation
import FactoryKit
import SwiftUI

@MainActor
@Observable
public final class AppRouter {
    public var selectedTab: Tab = .wishlist
    
    public var ideasPath = NavigationPath()
    public var wishlistPath = NavigationPath()
    public var friendsPath = NavigationPath()
    
    public enum Tab: Hashable {
        case ideas, wishlist, friends
    }
    
    public init() {}
}

/// Добавляем роутер контейнер зависимостей
extension Container {
    public var appRouter: Factory<AppRouter> {
        Factory(self) { @MainActor in AppRouter() }.singleton
    }
}
