//
//  File.swift
//  Ideas
//
//  Created by Ильгам Ахматдинов on 08.04.2026.
//

import SwiftUI

extension Ideas {
    @Observable
    final class ViewModel {
        
        private let router: InternalRoutingProtocol
        
        init(router: InternalRoutingProtocol) {
            self.router = router
        }
        
        func didTapDetail(title: String) {
            router.navigate(to: .details(title: title))
        }
    }
}
