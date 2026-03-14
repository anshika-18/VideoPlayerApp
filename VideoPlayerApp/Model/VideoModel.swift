//
//  VideoModel.swift
//  VideoPlayerApp
//
//  Created by Anshika Jain on 13/03/26.
//

import Foundation

struct Video: Identifiable, Decodable {
    let id: Int
    let image: String
    let video_files: [VideoFile]
    let user: User
    let duration: Int

    var formattedDuration: String {
        let minutes = duration / 60
        let seconds = duration % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
}

struct VideoFile: Identifiable, Decodable {
    let id: Int
    let link: String
    let quality: String
}

struct User: Decodable {
    let name: String
}

struct PexelsResponse: Decodable {
    let videos: [Video]
    let page: Int
    let per_page: Int
    let total_results: Int?
    let url: String?
    let next_page: String?
}
