//
//  FavoritesManager.swift
//  homeworkSwiftUI
//
//  Created by kubmakk on 7/11/25.
//

import SwiftUI
import Combine

class FavoritesManager: ObservableObject {
    @Published var favoriteIds: Set<String> = []
    
    private let favoritesKey = "favoritePostIds"
    
    init() {
        loadFavorites()
    }
    
    func toggleFavorite(_ postId: String) {
        if favoriteIds.contains(postId) {
            favoriteIds.remove(postId)
        } else {
            favoriteIds.insert(postId)
        }
        saveFavorites()
    }
    
    func isFavorite(_ postId: String) -> Bool {
        favoriteIds.contains(postId)
    }
    
    var favoritePosts: [Post] {
        postsData.filter { favoriteIds.contains($0.id) }
    }
    
    private func saveFavorites() {
        let array = Array(favoriteIds)
        UserDefaults.standard.set(array, forKey: favoritesKey)
    }
    
    private func loadFavorites() {
        if let array = UserDefaults.standard.array(forKey: favoritesKey) as? [String] {
            favoriteIds = Set(array)
        }
    }
}

