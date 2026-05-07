//
//  SwiftUIView.swift
//  Friends
//
//  Created by Ильгам Ахматдинов on 04.04.2026.
//

import SwiftUI

extension FriendsList {

    struct Screen: View {
        @State var viewModel: ViewModel

        var body: some View {
            List {
                Button("Details") { viewModel.didTapFriend(name: "Ilgam")}
            }
            .navigationDestination(for: InternalRoute.self) { route in
                ViewFactory.view(for: route)
            }
        }
    }
}

#Preview {
    let mockInteractor = FriendsList.MockFriendsInteractor()
    let mockRouter = FriendsList.MockFriendsRouter()
    
    FriendsList.Screen(
        viewModel: FriendsList.ViewModel(interactor: mockInteractor, router: mockRouter)
    )
}
