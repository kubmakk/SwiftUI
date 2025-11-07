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
    }
}

#Preview {
    NavigationView {
        InfoDetails(post: postsData[0])
            .environmentObject(AppSettings())
    }
}

