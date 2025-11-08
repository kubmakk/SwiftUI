//
//  InfoView.swift
//  homeworkSwiftUI
//
//  Created by kubmakk on 7/11/25.
//

import SwiftUI

struct InfoView: View {
    var titleOn: Bool
    
    var body: some View {
        NavigationView {
            List(postsData) { post in
                NavigationLink(destination: InfoDetails(post: post)) {
                    InfoRow(post: post)
                }
            }
            .navigationTitle(titleOn ? "Советы по Swift" : "")
        }
    }
}

#Preview {
    InfoView(titleOn: true)
        .environmentObject(AppSettings())
        .environmentObject(FavoritesManager())
}

