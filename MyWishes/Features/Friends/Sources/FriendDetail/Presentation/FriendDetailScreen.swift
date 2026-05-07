//
//  SwiftUIView.swift
//  Friends
//
//  Created by Ильгам Ахматдинов on 16.04.2026.
//

import SwiftUI

extension FriendDetail {
    /// View профиля друга
    struct Screen: View {
        
        @State var viewModel: ViewModel

        var body: some View {
            Group {
                VStack {
                    Button {
                        viewModel.defaultState()
                    } label: {
                        Text("Default state")
                    }

                    switch viewModel.state {
                    case .idle:
                        Text("IDLE")
                    case .loading:
                        Text("LOADINg")
                    case .success:
                        Text("Success")
                    case .error:
                        Text("ERROR")
                    }
                }
            }
            .navigationTitle("Friend Detail Screen")
            .task {
                await viewModel.loadFriendDetails()
            }
        }
    }
}

#Preview {
    FriendDetail.Screen(viewModel: FriendDetail.ViewModel(name: "Ilgam"))
}
