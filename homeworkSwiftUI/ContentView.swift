//
//  ContentView.swift
//  homeworkSwiftUI
//
//  Created by kubmakk on 7/11/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView{
            InfoView()
                .tabItem {
                    Label("Info", systemImage: "info.circle")
                }
            HelloView()
                .tabItem {
                    Label("Hello", systemImage: "hand.thumbsup")
                }
        }

    }
}

#Preview {
    ContentView()
}
