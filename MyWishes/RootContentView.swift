//
//  RootContentView.swift
//  MyWishes
//
//  Created by Ильгам Ахматдинов on 08.04.2026.
//

import SwiftUI
import Friends
import Ideas
import Wishlist
import FactoryKit
import Navigation

struct RootContentView: View {
    
    @Injected(\.appRouter) private var router
    
    var body: some View {
        @Bindable var router = router
        
        // Связываем TabView с selectedTab из AppRouter
        TabView(selection: $router.selectedTab) {
            
            // --- ТАБ 1: ИДЕИ ---
            NavigationStack(path: $router.ideasPath) {
                Ideas.Assembly.buildView()
            }
            .tabItem { Label("Ideas", systemImage: "lightbulb") }
            .tag(AppRouter.Tab.ideas)
            
            // --- ТАБ 2: ЖЕЛАНИЯ ---
            NavigationStack(path: $router.wishlistPath) {
                Wishlist.Assembly.buildView()
            }
            .tabItem { Label("Wishlist", systemImage: "star") }
            .tag(AppRouter.Tab.wishlist)
            
            // --- ТАБ 3: ДРУЗЬЯ ---
            NavigationStack(path: $router.friendsPath) {
                FriendsList.Assembly.buildView()
            }
            .tabItem { Label("Friends", systemImage: "person.2") }
            .tag(AppRouter.Tab.friends)
        }
    }
}

#Preview {
    RootContentView()
}
