//
//  ContentView.swift
//  homeworkSwiftUI
//
//  Created by kubmakk on 7/11/25.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var settings: AppSettings
    @EnvironmentObject var favoritesManager: FavoritesManager
    @AppStorage("titleOn") private var titleOn: Bool = true
    
    var body: some View {
        TabView {
            InfoView(titleOn: titleOn)
                .tabItem {
                    Label("База знаний", systemImage: "book.fill")
                }
            
            Group {
                if favoritesManager.favoritePosts.isEmpty {
                    FavoritesView()
                        .tabItem {
                            Label("Избранное", systemImage: "heart.fill")
                        }
                } else {
                    FavoritesView()
                        .tabItem {
                            Label("Избранное", systemImage: "heart.fill")
                        }
                        .badge(favoritesManager.favoritePosts.count)
                }
            }
            
            SettingsView(titleOn: $titleOn)
                .tabItem {
                    Label("Настройки", systemImage: "gear")
                }
        }
        .preferredColorScheme(settings.darkModeEnabled ? .dark : .light)
        .accentColor(settings.themeColor)
    }
}

#Preview {
    ContentView()
        .environmentObject(AppSettings())
        .environmentObject(FavoritesManager())
}
