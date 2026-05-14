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
        
        let columns: [GridItem] = [
            GridItem(.flexible(), spacing: 16) ,
            GridItem(.flexible(), spacing: 16)
        ]
        
        var body: some View {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(wishes) { wish in
                        Wish.ContentView(wish: wish)
                    }
                }
                .padding()
            }
        }
    }
}


#Preview {
    Wishlist.WishesGridView(
        wishes: Wishlist.Wish.Model.mockWishes()
    )
}
