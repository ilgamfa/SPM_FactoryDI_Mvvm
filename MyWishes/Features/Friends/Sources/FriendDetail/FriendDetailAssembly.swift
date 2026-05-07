//
//  File.swift
//  Friends
//
//  Created by Ильгам Ахматдинов on 16.04.2026.
//

import SwiftUI

enum FriendDetail {}

extension FriendDetail {
    @MainActor
    enum Assembly {
        static func buildView(name: String) -> some View {
            return Screen(viewModel: ViewModel(name: name))
        }
    }
}
