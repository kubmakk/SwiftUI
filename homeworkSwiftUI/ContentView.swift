//
//  ContentView.swift
//  homeworkSwiftUI
//
//  Created by kubmakk on 7/11/25.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var settings: AppSettings
    
    var body: some View {
        TabView {
            InfoView()
                .tabItem {
                    Label("База знаний", systemImage: "book.fill")
                }
            
            HelloView()
                .tabItem {
                    Label("Hello", systemImage: "star.fill")
                }
            
            SettingsView()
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
}
