//
//  SplashScreen.swift
//  Youtube
//
//  The in-app splash: plays the YouTube Lottie animation once, then
//  calls `onFinished` from the animation's own completion so the host
//  can swap in the main app — no separate timer to drift out of sync.
//

import SwiftUI

struct SplashScreen: View {
    /// Invoked once the splash has finished playing.
    var onFinished: () -> Void

    var body: some View {
        LottieView(name: "youtube", loopmode: .playOnce, animationSpeed: 1, onFinished: onFinished)
            .scaleEffect(0.4)
    }
}

#Preview {
    ZStack {
        Theme.Palette.background.ignoresSafeArea()
        SplashScreen(onFinished: {})
    }
}
