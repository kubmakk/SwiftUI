//
//  homeworkSwiftUIApp.swift
//  homeworkSwiftUI
//
//  Created by kubmakk on 7/11/25.
//

import SwiftUI

@main
struct homeworkSwiftUIApp: App {
    @StateObject private var settings = AppSettings()
    @StateObject private var favoritesManager = FavoritesManager()

    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(settings)
                .environmentObject(favoritesManager)
        }
    }
}
