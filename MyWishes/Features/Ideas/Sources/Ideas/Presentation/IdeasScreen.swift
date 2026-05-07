//
//  SwiftUIView.swift
//  Ideas
//
//  Created by Ильгам Ахматдинов on 08.04.2026.
//

import SwiftUI

extension Ideas {
    struct Screen: View {
       @State var viewModel: ViewModel
        
        var body: some View {
            Text("Ideas View")
            
            Button {
                viewModel.didTapDetail(title: "Beer")
            } label: {
                Text("Tap to open detail")
            }
            .navigationDestination(for: InternalRoute.self) { route in
                ViewFactory.view(for: route)
            }
        }
    }
}

//#Preview {
//    Ideas.IdeasView(viewModel: Ideas.ViewModel())
//}
