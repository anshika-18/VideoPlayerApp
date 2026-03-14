//
//  VideoPlayerView.swift
//  VideoPlayerApp
//
//  Created by Anshika Jain on 14/03/26.
//


import SwiftUI
import AVKit
import SDWebImageSwiftUI

struct VideoPlayerView: View {
    @State private var currentVideo: Video
    let allVideos: [Video]
    
    @State private var player = AVPlayer()
    @State private var isPlaying = true
    @State private var showControls = true

    init(video: Video, allVideos: [Video]) {
        _currentVideo = State(initialValue: video)
        self.allVideos = allVideos
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                // MARK: - Video Player Section
                ZStack {
                    VideoPlayer(player: player)
                        .frame(height: 350)
                        .background(Color.black)
                    
                    if showControls {
                        playerControls
                    }
                }
                .onTapGesture {
                    withAnimation { showControls.toggle() }
                }

                // MARK: - Video Information
                VStack(alignment: .leading, spacing: 8) {
                    Text(currentVideo.user.name + "'s Creation")
                        .font(.title3)
                        .bold()
                        .padding(.top, 16)
                    
                    HStack {
                        Image(systemName: "clock")
                        Text(currentVideo.formattedDuration)
                        Spacer()
                        Image(systemName: "arrow.down.circle")
                        Text("HD Available")
                    }
                    .font(.caption)
                    .foregroundColor(.secondary)
                    
                    Divider().padding(.vertical, 12)
                    
                    // MARK: - Up Next Section
                    HStack {
                        Text("Up Next")
                            .font(.headline)
                        Spacer()
                        Text("\(allVideos.count) Videos")
                            .font(.caption)
                            .foregroundColor(.blue)
                    }
                    .padding(.bottom, 8)
                    
                    NextUpList(videos: upNextVideos, currentPlayingID: currentVideo.id) { selectedVideo in
                        playVideo(selectedVideo)
                    }
                }
                .padding(.horizontal)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(false)
        .onAppear { playVideo(currentVideo) }
        .onDisappear { player.pause() }
    }

    var playerControls: some View {
        HStack(spacing: 40) {
            Button(action: playPrevious) {
                Image(systemName: "backward.fill")
                    .font(.title)
            }
            
            Button(action: togglePlayback) {
                Image(systemName: isPlaying ? "pause.fill" : "play.fill")
                    .font(.system(size: 44))
            }
            
            Button(action: playNext) {
                Image(systemName: "forward.fill")
                    .font(.title)
            }
        }
        .foregroundColor(.white)
        .padding()
        .background(Color.black.opacity(0.4))
        .clipShape(Capsule())
    }
    
    var upNextVideos: [Video] {
        guard let currentIndex = allVideos.firstIndex(where: { $0.id == currentVideo.id }) else {
            return []
        }
        
        let startIndex = max(0, currentIndex - 2)
        let endIndex = min(startIndex + 6, allVideos.count)
        
        if startIndex >= allVideos.count {
            return []
        }
        
        return Array(allVideos[startIndex..<endIndex])
    }

    // MARK: - Logic functions
    func playVideo(_ video: Video) {
        self.currentVideo = video
        guard let link = video.video_files.first(where: { $0.quality == "hd" })?.link ?? video.video_files.first?.link,
              let url = URL(string: link) else { return }
        
        let playerItem = AVPlayerItem(url: url)
        player.replaceCurrentItem(with: playerItem)
        player.play()
        isPlaying = true
        
        NotificationCenter.default.addObserver(forName: .AVPlayerItemDidPlayToEndTime, object: playerItem, queue: .main) { _ in
            playNext()
        }
    }

    func togglePlayback() {
        isPlaying ? player.pause() : player.play()
        isPlaying.toggle()
    }

    func playNext() {
        if let index = allVideos.firstIndex(where: { $0.id == currentVideo.id }), index + 1 < allVideos.count {
            playVideo(allVideos[index + 1])
        }
    }

    func playPrevious() {
        if let index = allVideos.firstIndex(where: { $0.id == currentVideo.id }), index > 0 {
            playVideo(allVideos[index - 1])
        }
    }
}
