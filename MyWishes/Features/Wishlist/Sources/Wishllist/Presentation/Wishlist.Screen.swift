//
//  SwiftUIView.swift
//  Wishlist
//
//  Created by Ильгам Ахматдинов on 08.04.2026.
//

import SwiftUI

extension Wishlist {
    struct Screen: View {
        
        var viewModel: ViewModel

        var body: some View {
            content.task {
                await viewModel.start()
            }
            .navigationDestination(for: InternalRoute.self) { route in
                ViewFactory.view(for: route)
            }
        }
        
        @ViewBuilder
        private var content: some View {
            switch viewModel.state {
            case .idle:
                Text("IDLE")
            case .loading:
                Text("loading")
            case .success(let screenData):
                ScrollView {
                    ProfileCard.ContentView(model: screenData.profileCard) {
                        viewModel.onNotificationTap()
                    }
                    .padding()
                    
                    Event.CarouselView(
                        events: screenData.events,
                        selectedEventId: viewModel.selectedEventId,
                        onEventSelect: { eventId in
                            withAnimation(.easeInOut(duration: 0.2)) {
                                viewModel.selectEvent(id: eventId)
                            }
                        }
                    )
                    
                    WishesGridView(wishes: screenData.wishes)
                }
                .background(.blue.opacity(0.1))
            case .error(let error):
                ContentUnavailableView(error, systemImage: "person")
            }
        }
    }
}


#Preview {
    Wishlist.Screen(viewModel: Wishlist.ViewModel(interactor: Wishlist.MockInteractor(), router: Wishlist.MockWishlistRouter()))
}
