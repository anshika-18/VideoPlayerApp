//
//  VideoViewModel.swift
//  VideoPlayerApp
//
//  Created by Anshika Jain on 13/03/26.
//

import Foundation

class VideoViewModel: ObservableObject {
    @Published var videos: [Video] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var selectedVideoIndex: Int = 0
    var currentPage = 1
    let perPage = 12
    private let apiKey = "YOUR_PEXELS_API_KEY"


    func loadPopularVideos() {
        isLoading = true
        errorMessage = nil

        let urlString = "https://api.pexels.com/videos/popular?page=\(currentPage)&per_page=\(perPage)"

        guard let url = URL(string: urlString) else {
            errorMessage = "Invalid URL"
            isLoading = false
            return
        }

        var request = URLRequest(url: url)
        request.setValue(apiKey, forHTTPHeaderField: "Authorization")
        URLSession.shared.dataTask(with: request) { data, response, error in
            DispatchQueue.main.async {
                self.isLoading = false

                if let error = error {
                    self.errorMessage = error.localizedDescription
                    return
                }

                guard let data = data else {
                    self.errorMessage = "No data received"
                    return
                }

                do {
                    let decodedResponse = try JSONDecoder().decode(PexelsResponse.self, from: data)
                    self.videos.append(contentsOf: decodedResponse.videos)
                    print("Got data")
                    self.currentPage += 1
                } catch {
                    self.errorMessage = "Error decoding JSON: \(error.localizedDescription)"
                }
            }
        }.resume()
    }
}
