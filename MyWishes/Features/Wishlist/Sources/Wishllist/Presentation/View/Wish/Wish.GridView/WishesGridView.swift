//
//  WishlistView.swift
//  Wishlist
//
//  Created by Ильгам Ахматдинов on 05.05.2026.
//

import SwiftUI

extension Wishlist {
    struct WishesGridView: View {
        
        let wishes: [Wish.Model]
        
        var body: some View {
            LazyVGrid(
                columns: [GridItem],
                alignment: .leading,
                spacing: 10,
                pinnedViews: .sectionHeaders) {
                    <#code#>
                }
        }
    }
}


#Preview {
    Wishlist.WishesGridView(
        wishes: Wishlist.Wish.Model.mockWishes()
    )
}
