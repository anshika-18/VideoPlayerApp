//
//  NextUpList.swift
//  VideoPlayerApp
//
//  Created by Anshika Jain on 14/03/26.
//

import SwiftUI
import SDWebImageSwiftUI

struct NextUpList: View {
    let videos: [Video]
    let currentPlayingID: Int
    var onSelect: (Video) -> Void

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            VStack(spacing: 15) {
                ForEach(videos) { video in
                    HStack(alignment: .top, spacing: 12) {
                        WebImage(url: URL(string: video.image))
                            .resizable()
                            .scaledToFill()
                            .frame(width: 140, height: 90)
                            .cornerRadius(10)
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(video.id == currentPlayingID ? Color.blue : Color.clear, lineWidth: 3)
                            )
                        
                        VStack(alignment: .leading, spacing: 10) {
                            Text(video.user.name)
                                .font(.headline)
                                .fontWeight(video.id == currentPlayingID ? .bold : .regular)
                                .lineLimit(1)

                            Text(video.formattedDuration)
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        .padding(.top, 10)
                        Spacer()
                    }
                    .onTapGesture {
                        onSelect(video)
                    }
                }
            }
        }
    }
}
