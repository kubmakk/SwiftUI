//
//  AppSettings.swift
//  homeworkSwiftUI
//
//  Created by kubmakk on 7/11/25.
//

import SwiftUI
import Combine

class AppSettings: ObservableObject {
    @Published var notificationsEnabled: Bool = false
    @Published var darkModeEnabled: Bool = false
    @Published var selectedTheme: String = "Синяя"
    @Published var fontSize: Double = 16.0
    
    init() {
        self.notificationsEnabled = UserDefaults.standard.bool(forKey: "notificationsEnabled")
        self.darkModeEnabled = UserDefaults.standard.bool(forKey: "darkModeEnabled")
        self.selectedTheme = UserDefaults.standard.string(forKey: "selectedTheme") ?? "Синяя"
        self.fontSize = UserDefaults.standard.double(forKey: "fontSize") != 0 ? UserDefaults.standard.double(forKey: "fontSize") : 16.0
        
        // Сохраняем изменения в UserDefaults при изменении свойств
        setupObservers()
    }
    
    private func setupObservers() {
        $notificationsEnabled
            .dropFirst()
            .sink { UserDefaults.standard.set($0, forKey: "notificationsEnabled") }
            .store(in: &cancellables)
        
        $darkModeEnabled
            .dropFirst()
            .sink { UserDefaults.standard.set($0, forKey: "darkModeEnabled") }
            .store(in: &cancellables)
        
        $selectedTheme
            .dropFirst()
            .sink { UserDefaults.standard.set($0, forKey: "selectedTheme") }
            .store(in: &cancellables)
        
        $fontSize
            .dropFirst()
            .sink { UserDefaults.standard.set($0, forKey: "fontSize") }
            .store(in: &cancellables)
    }
    
    var themeColor: Color {
        switch selectedTheme {
        case "Синяя": return .blue
        case "Зелёная": return .green
        case "Красная": return .red
        case "Фиолетовая": return .purple
        default: return .blue
        }
    }
    
    private var cancellables = Set<AnyCancellable>()
}
