//
//  FavoritesView.swift
//  homeworkSwiftUI
//
//  Created by kubmakk on 7/11/25.
//

import SwiftUI

struct FavoritesView: View {
    @EnvironmentObject var settings: AppSettings
    @EnvironmentObject var favoritesManager: FavoritesManager
    @State private var showEmptyAnimation = false
    
    var body: some View {
        NavigationView {
            Group {
                if favoritesManager.favoritePosts.isEmpty {
                    VStack(spacing: 20) {
                        Image(systemName: "heart.slash.fill")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 100, height: 100)
                            .foregroundColor(settings.themeColor.opacity(0.3))
                            .scaleEffect(showEmptyAnimation ? 1.0 : 0.8)
                            .animation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true), value: showEmptyAnimation)
                        
                        Text("Нет избранных советов")
                            .font(.system(size: settings.fontSize + 4, weight: .semibold))
                            .foregroundColor(.secondary)
                        
                        Text("Добавьте советы в избранное, нажав ❤️ на странице деталей")
                            .font(.system(size: settings.fontSize - 2))
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 40)
                    }
                    .onAppear {
                        showEmptyAnimation = true
                    }
                } else {
                    List {
                        ForEach(favoritesManager.favoritePosts) { post in
                            NavigationLink(destination: InfoDetails(post: post)) {
                                InfoRow(post: post)
                            }
                            .transition(.asymmetric(
                                insertion: .move(edge: .leading).combined(with: .opacity),
                                removal: .move(edge: .trailing).combined(with: .opacity)
                            ))
                        }
                        .onDelete(perform: removeFromFavorites)
                    }
                    .animation(.spring(), value: favoritesManager.favoritePosts.count)
                }
            }
            .navigationTitle("Избранное")
        }
    }
    
    private func removeFromFavorites(at offsets: IndexSet) {
        offsets.forEach { index in
            let post = favoritesManager.favoritePosts[index]
            withAnimation {
                favoritesManager.toggleFavorite(post.id)
            }
        }
    }
}

#Preview {
    FavoritesView()
        .environmentObject(AppSettings())
        .environmentObject(FavoritesManager())
}

