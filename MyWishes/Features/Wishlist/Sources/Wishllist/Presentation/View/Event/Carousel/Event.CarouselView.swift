//
//  SwiftUIView.swift
//  Wishlist
//
//  Created by Ильгам Ахматдинов on 06.05.2026.
//

import SwiftUI

extension Wishlist.Event {
    struct CarouselView: View {
        
        let events: [Model]
        let selectedEventId: String?
        let onEventSelect: (String) -> Void
        
        var body: some View {
            ScrollView(.horizontal) {
                LazyHStack(spacing: 8) {
                    ForEach(events) { event in
                        ContentView(
                            model: event,
                            isSelected: event.id == selectedEventId,
                            action: { eventId in
                                onEventSelect(eventId)
                            }
                        )
                    }
                }
                .scrollTargetLayout()
            }
            .scrollIndicators(.hidden)
            .contentMargins(.horizontal, 16, for: .scrollContent)
        }
    }
}

#Preview {
    Wishlist.Event.CarouselView(
        events: Wishlist.Event.Model.mockEvents(),
        selectedEventId: "1",
        onEventSelect: { _ in "1" }
    )
}
