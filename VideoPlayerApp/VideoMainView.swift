//
//  VideoMainView.swift
//  VideoPlayerApp
//
//  Created by Anshika Jain on 14/03/26.
//

import SwiftUI
import SDWebImageSwiftUI
import AVKit

struct VideoMainView: View {
    @StateObject var viewModel = VideoViewModel()
    
    let columns: [GridItem] = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        NavigationView {
            ScrollView {
                if viewModel.isLoading && viewModel.videos.isEmpty {
                    SkeletonGrid()
                } else {
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(viewModel.videos) { video in
                            NavigationLink(destination: VideoPlayerView(video: video, allVideos: viewModel.videos)) {
                                VideoCard(video: video)
                                    .onAppear {
                                        if video.id == viewModel.videos.last?.id {
                                            viewModel.loadPopularVideos()
                                        }
                                    }
                            }
                        }
                    }
                    .padding()
                }
                
                if viewModel.isLoading && !viewModel.videos.isEmpty {
                    ProgressView()
                }
            }
            .navigationTitle("Popular Videos")
            .onAppear {
                if viewModel.videos.isEmpty {
                    viewModel.loadPopularVideos()
                }
            }
        }
    }
}

#Preview {
    VideoMainView(viewModel: .init())
}
