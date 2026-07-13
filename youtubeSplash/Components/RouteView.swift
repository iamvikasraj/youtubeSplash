//
//  RouteView.swift
//  youtubeSplash
//
//  Full-screen page pushed for the navigation destinations
//  (search, notifications, shareplay, create), plus a simple
//  "coming soon" body reused by the not-yet-built tab screens.
//

import SwiftUI

struct RouteView: View {
    let route: AppRoute

    var body: some View {
        VStack(spacing: 14) {
            Image(systemName: route.systemImage)
                .font(.system(size: 44))
                .foregroundStyle(.white.opacity(0.85))
            Text(route.title)
                .font(.title2.bold())
                .foregroundStyle(.white)
            Text("This \(route.title) page is a placeholder.")
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.6))
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Theme.Palette.background.ignoresSafeArea())
        .navigationTitle(route.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

/// Centered placeholder body for tabs whose real content isn't built yet.
struct ComingSoonView: View {
    let title: String

    var body: some View {
        VStack(spacing: 10) {
            Text(title)
                .font(.largeTitle.bold())
                .foregroundStyle(.white)
            Text("Coming soon")
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.6))
        }
        .frame(maxWidth: .infinity, minHeight: 520)
    }
}
