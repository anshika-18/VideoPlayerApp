//
//  VideoCard.swift
//  VideoPlayerApp
//
//  Created by Anshika Jain on 14/03/26.
//

import SwiftUI
import SDWebImageSwiftUI

struct VideoCard: View {
    let video: Video

    var body: some View {
        VStack(alignment: .leading) {
            WebImage(url: URL(string: video.image))
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: (UIScreen.main.bounds.width - 52) / 3.0, height: (UIScreen.main.bounds.width - 52) / 3.0)
                .clipped()
                .cornerRadius(5)

            Text(video.user.name)
                .font(.caption)
                .fontWeight(.bold)
                .foregroundColor(.primary)
                .lineLimit(1)

            Text(video.formattedDuration)
                .font(.caption2)
                .foregroundColor(.gray)
        }
    }
}
