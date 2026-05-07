//
//  EventsCarouselView.swift
//  Wishlist
//
//  Created by Ильгам Ахматдинов on 05.05.2026.
//

import SwiftUI

extension Wishlist.Event {
    
    struct ContentView: View {
        let model: Model
        let isSelected: Bool
        let action: (String) -> Void
        
        var body: some View {
            Button(action: {
                action(model.id)
            }, label: {
                Text(model.title)
                    .font(.subheadline)
                    .fontWeight(isSelected ? .semibold : .regular)
            })
            // 👇 Применяем наш собственный стиль!
            .buttonStyle(EventCarouselButtonStyle(isSelected: isSelected))
        }
    }
}

struct EventCarouselButtonStyle: ButtonStyle {
    
    let isSelected: Bool
    
    func makeBody(configuration: Configuration) -> some View { // 👈 Исправлено здесь
        configuration.label
        // 1. Внутренние отступы самой кнопки
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
        // 2. Цвет текста
            .foregroundColor(isSelected ? .white : .primary)
        // 3. Цвет фона
            .background(
                isSelected
                ? Color.blue // Цвет выбранной (Prominent)
                : Color.gray.opacity(0.1) // Легкий фон для невыбранной
            )
        // 4. Форма кнопки (капсула)
            .clipShape(Capsule())
        // 5. Анимация уменьшения при нажатии (как в App Store)
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .animation(.easeInOut(duration: 0.2), value: configuration.isPressed)
    }
}

#Preview {
    Wishlist.Event.ContentView(
        model: .init(id: "1", title: "Preview event"),
        isSelected: true,
        action: {_ in "1"}
    )
}
