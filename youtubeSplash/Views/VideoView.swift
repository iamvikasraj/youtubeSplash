//
//  VideoView.swift
//  youtubeSplash
//
//  Created by Vikas Yadav on 25/04/24.
//

import SwiftUI
import AVFoundation

struct VideoView: View {
    /// The active feed filter; kept for API compatibility with the header.
    let filter: String

    /// The row currently in focus; it autoplays while the others show a poster.
    @State private var activeVideo: FeedVideo.ID?

    private var videos: [FeedVideo] { FeedVideo.filtered(by: filter) }

    var body: some View {
        // No ScrollView here: the parent screen wraps this in one.
        LazyVStack(spacing: 0) {
            ForEach(videos) { video in
                VStack(spacing: 0) {
                    thumbnail(for: video)
                    infoRow(for: video)
                }
            }
        }
        // Re-render (and animate) when the selected filter changes the list.
        .animation(.easeInOut(duration: 0.2), value: filter)
    }

    // Avatar + title + metadata + "more" button, matching the Figma card.
    private func infoRow(for video: FeedVideo) -> some View {
        HStack(alignment: .top, spacing: 4) {
            HStack(alignment: .top, spacing: 10) {
                Text(video.monogram)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(.white)
                    .minimumScaleFactor(0.5)
                    .lineLimit(1)
                    .frame(width: 36, height: 36)
                    .background(Color(hex: video.logoHex), in: Circle())

                VStack(alignment: .leading, spacing: 4) {
                    Text(video.title)
                        .font(.system(size: 15))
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
                .frame(width: 20, height: 20)
        }
        .padding(.horizontal, 15)
        .padding(.vertical, 12)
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

    // Thumbnail — edge-to-edge, 16:9 like the real feed. The poster sits behind
    // a muted, looping player that plays only while this row is in focus.
    private func thumbnail(for video: FeedVideo) -> some View {
        ZStack {
            PosterImage(url: video.videoURL)
            if activeVideo == video.id {
                LoopingPlayer(url: video.videoURL)
                    .transition(.opacity)
            }
        }
        .aspectRatio(16.0 / 9.0, contentMode: .fit)
        .frame(maxWidth: .infinity)
        .background(Theme.Palette.mediaPlaceholder)
        .clipped()
        // Autoplay the row once it's mostly on screen. We only *take over* on
        // becoming visible and never clear on leaving, so the current video keeps
        // playing until the next row claims focus — this avoids spinning players
        // up and down (and the AVFoundation "invalidated" log spam) when a row
        // wobbles across the threshold mid-scroll.
        .onScrollVisibilityChange(threshold: 0.7) { visible in
            if visible {
                activeVideo = video.id
            }
        }
    }
}

/// A muted, seamlessly-looping video with no playback controls, used as the
/// feed's autoplaying preview.
private struct LoopingPlayer: UIViewRepresentable {
    let url: URL

    func makeCoordinator() -> Coordinator { Coordinator() }

    func makeUIView(context: Context) -> PlayerLayerView {
        let view = PlayerLayerView()
        view.playerLayer.videoGravity = .resizeAspectFill

        let item = AVPlayerItem(url: url)
        let queue = AVQueuePlayer(playerItem: item)
        queue.isMuted = true
        context.coordinator.looper = AVPlayerLooper(player: queue, templateItem: item)
        context.coordinator.player = queue

        view.playerLayer.player = queue
        queue.play()
        return view
    }

    func updateUIView(_ uiView: PlayerLayerView, context: Context) {}

    static func dismantleUIView(_ uiView: PlayerLayerView, coordinator: Coordinator) {
        coordinator.player?.pause()
        uiView.playerLayer.player = nil
    }

    final class Coordinator {
        var player: AVQueuePlayer?
        var looper: AVPlayerLooper?
    }
}

/// A `UIView` whose backing layer is an `AVPlayerLayer`.
private final class PlayerLayerView: UIView {
    override static var layerClass: AnyClass { AVPlayerLayer.self }
    var playerLayer: AVPlayerLayer { layer as! AVPlayerLayer }
}

/// Renders the first frame of a remote video as a still poster. Generated
/// frames are cached so scrolling a row off and back on doesn't reload it.
private struct PosterImage: View {
    let url: URL
    @State private var image: UIImage?

    private static let cache = NSCache<NSURL, UIImage>()

    var body: some View {
        Group {
            if let image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            } else {
                Theme.Palette.mediaPlaceholder
            }
        }
        .task(id: url) {
            if let cached = Self.cache.object(forKey: url as NSURL) {
                image = cached
                return
            }
            if let frame = await Self.firstFrame(of: url) {
                Self.cache.setObject(frame, forKey: url as NSURL)
                image = frame
            }
        }
    }

    private static func firstFrame(of url: URL) async -> UIImage? {
        let asset = AVURLAsset(url: url)
        let generator = AVAssetImageGenerator(asset: asset)
        generator.appliesPreferredTrackTransform = true
        let time = CMTime(seconds: 0.1, preferredTimescale: 600)
        guard let cgImage = try? await generator.image(at: time).image else {
            return nil
        }
        return UIImage(cgImage: cgImage)
    }
}

#Preview {
    ScrollView {
        VideoView(filter: "All")
    }
    .background(Theme.Palette.background)
}
