//
//  ContentView.swift
//  homeworkSwiftUI
//
//  Created by kubmakk on 7/11/25.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var settings: AppSettings
    @AppStorage("titleOn") private var titleOn: Bool = true
    
    var body: some View {
        TabView {
            InfoView(titleOn: titleOn)
                .tabItem {
                    Label("База знаний", systemImage: "book.fill")
                }
            
            HelloView()
                .tabItem {
                    Label("Hello", systemImage: "star.fill")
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
}
