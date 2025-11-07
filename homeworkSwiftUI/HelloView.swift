//
//  HelloView.swift
//  homeworkSwiftUI
//
//  Created by kubmakk on 7/11/25.
//

import SwiftUI

struct HelloView: View {
    @EnvironmentObject var settings: AppSettings
    
    var body: some View {
        Text("Hello world")
            .font(.system(size: settings.fontSize + 16, weight: .bold))
            .foregroundColor(settings.themeColor)
    }
}

#Preview {
    HelloView()
        .environmentObject(AppSettings())
}

