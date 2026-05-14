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
            
            Tab("Ideas", systemImage: "lightbulb", value: AppRouter.Tab.ideas) {
                NavigationStack(path: $router.ideasPath) {
                    Ideas.Assembly.buildView()
                }
            }
            
            Tab("Wishlist", systemImage: "star", value: AppRouter.Tab.wishlist) {
                NavigationStack(path: $router.wishlistPath) {
                    Wishlist.Assembly.buildView()
                }
            }
           
            Tab("Friends", systemImage: "person.2", value: AppRouter.Tab.friends) {
                NavigationStack(path: $router.friendsPath) {
                    FriendsList.Assembly.buildView()
                }
            }
        }
        .tabViewBottomAccessory {
            Image(systemName: "plus")
        }
        .tabBarMinimizeBehavior(.onScrollUp)
    }
}

#Preview {
    RootContentView()
}
