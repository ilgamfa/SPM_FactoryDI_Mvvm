//
//  SwiftUIView.swift
//  Wishlist
//
//  Created by Ильгам Ахматдинов on 05.05.2026.
//

import SwiftUI

extension Wishlist.ProfileCard {
    
    struct ContentView: View {
        let model: Model
        let onNotificationTap: () -> Void
        
        var body: some View {
            HStack(spacing: 16) {
                avatarView
                
                VStack(alignment: .leading) {
                    Text(model.name)
                        .font(.headline)
                    Text(model.statusText)
                        .font(.subheadline)
                }
                Spacer()
                notificationButton
            }
            // УБИРАЕМ .frame(height: 60)! Контент сам растянет карточку как надо.
            .padding(16) // Явно указываем паддинг, чтобы контролировать формулу
            .background(Color(uiColor: .secondarySystemBackground)) // Поддержка Dark Mode
            .clipShape(RoundedRectangle(cornerRadius: 48, style: .continuous)) // 32 (радиус круга) + 16 (паддинг)
            .shadow(color: .black.opacity(0.3), radius: 10)
        }
        
        private var avatarView: some View {
            Image(systemName: model.image)
                .resizable()
                .padding()
                .frame(width: 64, height: 64)
                .background {
                    Circle().fill(Color.orange.opacity(0.2))
                }
        }
        
        private var notificationButton: some View {
            Button(action: onNotificationTap) {
                Image(systemName: "bell.fill")
                    .font(.system(size: 18))
                    .foregroundStyle(.gray)
                    .frame(width: 44, height: 44)
                    .background(Color.white)
                    .clipShape(Circle())
                    .shadow(color: .black.opacity(0.08), radius: 4)
            }
        }

    }
}

#Preview {
    Wishlist.ProfileCard.ContentView(
        model: Wishlist.ProfileCard.Model.mock(),
        onNotificationTap: {}
    )
}
