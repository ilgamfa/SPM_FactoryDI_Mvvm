//
//  WishlistView.swift
//  Wishlist
//
//  Created by Ильгам Ахматдинов on 05.05.2026.
//

import SwiftUI

extension Wishlist {
    struct WishesGridView: View {
        var body: some View {
            LazyVStack {
                ForEach(0..<20) { index in
                        Text("\(index)")
                        .padding()
                }
            }
        }
    }
}


#Preview {
    Wishlist.WishesGridView()
}
