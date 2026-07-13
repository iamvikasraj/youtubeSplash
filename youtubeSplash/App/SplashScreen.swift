//
//  SplashScreen.swift
//  youtubeSplash
//
//  The in-app splash: plays the YouTube Lottie animation once, then
//  calls `onFinished` after `Theme.Splash.duration` so the host can
//  swap in the main app.
//

import SwiftUI

struct SplashScreen: View {
    /// Invoked once the splash has finished playing.
    var onFinished: () -> Void

    var body: some View {
        LottieView(name: "youtube", loopmode: .playOnce, animationSpeed: 1)
            .scaleEffect(0.4)
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + Theme.Splash.duration) {
                    onFinished()
                }
            }
    }
}

#Preview {
    ZStack {
        Theme.Palette.background.ignoresSafeArea()
        SplashScreen(onFinished: {})
    }
}
