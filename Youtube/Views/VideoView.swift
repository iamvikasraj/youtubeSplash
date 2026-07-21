//
//  VideoView.swift
//  Youtube
//
//  Created by Vikas Yadav on 25/04/24.
//

import SwiftUI

struct VideoView: View {
    /// The active feed filter; kept for API compatibility with the header.
    let filter: String

    private var videos: [FeedVideo] { FeedVideo.filtered(by: filter) }

    var body: some View {
        // No ScrollView here: the parent screen wraps this in one.
        // Figma: 5pt under chrome, 32pt between Shorts shelf and videos,
        // and 32pt between each long-form card.
        LazyVStack(spacing: 32) {
            HomeShortsShelf()

            ForEach(videos) { video in
                VStack(spacing: 0) {
                    thumbnail(for: video)
                    infoRow(for: video)
                }
            }
        }
        .padding(.top, 5)
        // Re-render (and animate) when the selected filter changes the list.
        .animation(.easeInOut(duration: 0.2), value: filter)
    }

    // Avatar + title + metadata + "more" button, matching the Figma card.
    private func infoRow(for video: FeedVideo) -> some View {
        HStack(alignment: .top, spacing: 0) {
            HStack(alignment: .top, spacing: 12) {
                // Figma: 36×36 circle, top-aligned with the title.
                Text(video.monogram)
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(.white)
                    .minimumScaleFactor(0.5)
                    .lineLimit(1)
                    .frame(width: 36, height: 36)
                    .background(Color(hex: video.logoHex), in: Circle())

                VStack(alignment: .leading, spacing: 4) {
                    Text(video.title)
                        .font(.system(size: 15, weight: .medium))
                        .tracking(0.15)
                        .foregroundStyle(.white)
                        .lineLimit(2)
                        .fixedSize(horizontal: false, vertical: true)

                    metadata(for: video)
                }
            }

            Spacer(minLength: 0)

            Image(systemName: "ellipsis")
                .font(.system(size: 15))
                .rotationEffect(.degrees(90))
                .foregroundStyle(.white)
                .frame(width: 32, height: 32)
        }
        .padding(12)
    }

    // "Channel name • 100 views • 2 weeks ago" with 2pt dot separators.
    private func metadata(for video: FeedVideo) -> some View {
        HStack(spacing: 4) {
            metaText(video.channel)
            dot
            metaText("\(video.views) views")
            dot
            metaText(video.age)
        }
    }

    private func metaText(_ text: String) -> some View {
        Text(text)
            .font(.system(size: 12))
            .tracking(0.12)
            .foregroundStyle(Theme.Palette.secondaryText)
            .lineLimit(1)
    }

    private var dot: some View {
        Circle()
            .fill(Theme.Palette.secondaryText)
            .frame(width: 2, height: 2)
    }

    // Thumbnail — edge-to-edge 16:9 muted loop from the portfolio URL.
    private func thumbnail(for video: FeedVideo) -> some View {
        FeedVideoThumb(url: video.videoURL)
            .aspectRatio(16.0 / 9.0, contentMode: .fit)
            .frame(maxWidth: .infinity)
            .clipped()
    }
}

#Preview {
    ScrollView {
        VideoView(filter: "All")
    }
    .background(Theme.Palette.background)
}
