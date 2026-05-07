//
//  File.swift
//  Ideas
//
//  Created by Ильгам Ахматдинов on 15.04.2026.
//

import SwiftUI

extension Ideas {
    
    /// Внутренние маршруты
    enum InternalRoute: Hashable {
        case details(title: String)
    }
    
    protocol InternalRoutingProtocol {
        func navigate(to route: InternalRoute)
    }
    
    final class InternalRouter: InternalRoutingProtocol {
        private let navigateTo: (InternalRoute) -> Void
        
        init(navigateTo: @escaping (InternalRoute) -> Void) {
            self.navigateTo = navigateTo
        }
        
        func navigate(to route: Ideas.InternalRoute) {
            navigateTo(route)
        }
    }
    
    enum ViewFactory {
        static func view(for route: InternalRoute) -> some View {
            switch route {
            case .details(let title):
                Text("detail screen for Idea")
                    .navigationTitle(title)
            }
        }
    }
}
