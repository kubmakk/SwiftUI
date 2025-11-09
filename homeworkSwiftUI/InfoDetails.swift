//
//  InfoDetails.swift
//  homeworkSwiftUI
//
//  Created by kubmakk on 7/11/25.
//

import SwiftUI

struct InfoDetails: View {
    let post: Post
    @EnvironmentObject var settings: AppSettings
    @EnvironmentObject var favoritesManager: FavoritesManager
    @State private var isFavoriteAnimating = false
    
    var isFavorite: Bool {
        favoritesManager.isFavorite(post.id)
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                post.image
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(maxWidth: .infinity)
                    .frame(height: 200)
                    .foregroundColor(settings.themeColor)
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 15)
                            .fill(settings.themeColor.opacity(0.1))
                    )
                
                VStack(alignment: .leading, spacing: 10) {
                    Text(post.title)
                        .font(.system(size: settings.fontSize + 8, weight: .bold))
                    
                    Divider()
                    
                    Text(post.description)
                        .font(.system(size: settings.fontSize))
                        .lineSpacing(5)
                }
                .padding(.horizontal)
                
                Spacer()
            }
            .padding()
        }
        .navigationTitle(post.title)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.5)) {
                        isFavoriteAnimating = true
                        favoritesManager.toggleFavorite(post.id)
                    }
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                        isFavoriteAnimating = false
                    }
                }) {
                    Image(systemName: isFavorite ? "heart.fill" : "heart")
                        .foregroundColor(isFavorite ? .red : .gray)
                        .font(.system(size: 22))
                        .scaleEffect(isFavoriteAnimating ? 1.3 : 1.0)
                        .rotationEffect(.degrees(isFavoriteAnimating ? 360 : 0))
                }
            }
        }
    }
}

#Preview {
    NavigationView {
        InfoDetails(post: postsData[0])
            .environmentObject(AppSettings())
            .environmentObject(FavoritesManager())
    }
}

