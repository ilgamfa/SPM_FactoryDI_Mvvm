//
//  File.swift
//  Wishlist
//
//  Created by Ильгам Ахматдинов on 03.05.2026.
//

import SwiftUI

enum WishDetail {}

extension WishDetail {
    
    @MainActor
    enum Assembly {
        static func buildView() -> some View {
            Screen(viewModel: ViewModel())
        }
    }
}
