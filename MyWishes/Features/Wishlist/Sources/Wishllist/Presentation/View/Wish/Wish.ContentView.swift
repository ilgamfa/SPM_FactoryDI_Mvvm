//
//  SwiftUIView.swift
//  Wishlist
//
//  Created by Ilgamfa on 09.05.2026.
//

import SwiftUI

extension Wishlist.Wish {
    
    struct ContentView: View {
        
        let wish: Model

        var body: some View {
            VStack(spacing: 16) {
                RoundedRectangle(cornerRadius: 13, style: .continuous)
                    .frame(maxWidth: .infinity)
                    .frame(height: 120)
                    .overlay {
                        Image(systemName: wish.image)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .foregroundStyle(.red)
                    }
                
                HStack {
                    Text(wish.title)
                        .font(.title2).bold()
                        .lineLimit(2)
                    
                    Spacer()
                    
                    Text(wish.price.formatted(.currency(code: wish.currencyCode)))
                        .font(.title2).bold()
                }
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 32, style: .continuous)
                    .fill(Color(.systemBackground))
                    .shadow(color: .secondary, radius: 5, x: 0, y: 5)
            )
        }
    }
}

#Preview {
    Wishlist.Wish.ContentView(
        wish: Wishlist.Wish.Model.mockWish()
    )
    .padding()
}
