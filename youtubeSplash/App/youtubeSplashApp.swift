//
//  youtubeSplashApp.swift
//  youtubeSplash
//
//  Created by Vikas Yadav on 20/04/24.
//

import SwiftUI

@main
struct youtubeSplashApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                // Dark-mode-only app: lock the color scheme so it never
                // renders a half-built light appearance.
                .preferredColorScheme(.dark)
        }
    }
}
