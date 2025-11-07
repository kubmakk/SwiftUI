//
//  InfoRow.swift
//  homeworkSwiftUI
//
//  Created by kubmakk on 7/11/25.
//

import SwiftUI

struct InfoRow: View {
    let post: Post
    
    var body: some View {
        HStack {
            post.image
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 50, height: 50)
            
            Text(post.title)
                .font(.system(size: 16, weight: .semibold))
            
            Spacer()
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    InfoRow(post: postsData[0])
}

