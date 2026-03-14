//
//  VideoPlayerAppApp.swift
//  VideoPlayerApp
//
//  Created by Anshika Jain on 13/03/26.
//

import SwiftUI

@main
struct VideoPlayerAppApp: App {
    var body: some Scene {
        WindowGroup {
            VideoMainView(viewModel: .init())
        }
    }
}
