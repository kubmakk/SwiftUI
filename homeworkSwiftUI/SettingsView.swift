//
//  SettingsView.swift
//  homeworkSwiftUI
//
//  Created by kubmakk on 7/11/25.
//

import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var settings: AppSettings
    @Environment(\.colorScheme) var colorScheme
    @Binding var titleOn: Bool
    
    let themes = ["Синяя", "Зелёная", "Красная", "Фиолетовая"]
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Общие настройки")) {
                    Text(colorScheme == .dark ? "Темная тема" : "Светлая тема")
                        .foregroundColor(colorScheme == .dark ? .white : .black)
                    
                    
                    Toggle("Включить уведомления", isOn: $settings.notificationsEnabled)
                    Toggle("Тёмная тема", isOn: $settings.darkModeEnabled)
                }
                
                Section(header: Text("Внешний вид")) {
                    Toggle("Показывать заголовок списка", isOn: $titleOn)
                    
                    if titleOn {
                        Text("Navigation title enabled")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }

                    Picker("Цветовая схема", selection: $settings.selectedTheme) {
                        ForEach(themes, id: \.self) { theme in
                            Text(theme)
                        }
                    }
                    .pickerStyle(.menu)
                    
                    VStack(alignment: .leading) {
                        Text("Размер шрифта: \(Int(settings.fontSize))")
                        Slider(value: $settings.fontSize, in: 12...24, step: 1)
                    }
                }
                
                Section {
                    Button(action: {
                        settings.notificationsEnabled = false
                        settings.darkModeEnabled = false
                        settings.selectedTheme = "Синяя"
                        settings.fontSize = 16.0
                    }) {
                        Text("Сбросить настройки")
                            .foregroundColor(.red)
                    }
                }
            }
            .navigationTitle("Настройки")
        }
    }
}

#Preview {
    SettingsView(titleOn: .constant(true))
        .environmentObject(AppSettings())
        .environmentObject(FavoritesManager())
}

