//
//  LoopingVideoView.swift
//  Youtube
//
//  Shorts: muted looping AVPlayerLayer.
//  Feed thumbs: first-frame stills via VideoThumbnailCache (fetched once per URL).
//

import AVFoundation
import SwiftUI
import UIKit

// MARK: - First-frame cache

/// Grabs the first video frame once per URL and keeps it in memory.
@MainActor
final class VideoThumbnailCache {
    static let shared = VideoThumbnailCache()

    private let cache = NSCache<NSURL, UIImage>()
    private var inFlight: [URL: Task<UIImage?, Never>] = [:]

    private init() {
        cache.countLimit = 40
    }

    func image(for url: URL) -> UIImage? {
        cache.object(forKey: url as NSURL)
    }

    func load(url: URL) async -> UIImage? {
        if let cached = image(for: url) { return cached }

        if let existing = inFlight[url] {
            return await existing.value
        }

        let task = Task { () -> UIImage? in
            let frame = await Self.generateFirstFrame(url: url)
            if let frame {
                self.cache.setObject(frame, forKey: url as NSURL)
            }
            self.inFlight[url] = nil
            return frame
        }
        inFlight[url] = task
        return await task.value
    }

    nonisolated private static func generateFirstFrame(url: URL) async -> UIImage? {
        let asset = AVURLAsset(url: url)
        let generator = AVAssetImageGenerator(asset: asset)
        generator.appliesPreferredTrackTransform = true
        // Cap decode size — feed thumbs are small; Shorts stills don't need 4K.
        generator.maximumSize = CGSize(width: 1280, height: 1280)

        do {
            let (cgImage, _) = try await generator.image(at: .zero)
            return UIImage(cgImage: cgImage)
        } catch {
            return nil
        }
    }
}

// MARK: - Feed thumbnail (static first frame)

struct FeedVideoThumb: View {
    let url: URL
    var cornerRadius: CGFloat = 0

    @State private var image: UIImage?

    var body: some View {
        // Layout from the offered size only — never the image's intrinsic pixels.
        // `scaledToFill` Image otherwise expands ZStacks / LazyVStacks (Home Shorts).
        Theme.Palette.mediaPlaceholder
            .overlay {
                if let image {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFill()
                }
            }
            .clipped()
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .task(id: url) {
                if let cached = VideoThumbnailCache.shared.image(for: url) {
                    image = cached
                    return
                }
                image = await VideoThumbnailCache.shared.load(url: url)
            }
    }
}

// MARK: - Looping player (Shorts)

struct LoopingVideoView: UIViewRepresentable {
    let url: URL
    var isPlaying: Bool = true
    /// `.resizeAspectFill` for cards/Shorts; `.resizeAspect` if you need letterboxing.
    var videoGravity: AVLayerVideoGravity = .resizeAspectFill

    func makeUIView(context: Context) -> PlayerContainerView {
        let view = PlayerContainerView()
        view.videoGravity = videoGravity
        view.load(url: url)
        view.setPlaying(isPlaying)
        return view
    }

    func updateUIView(_ uiView: PlayerContainerView, context: Context) {
        if uiView.currentURL != url {
            uiView.load(url: url)
        }
        uiView.videoGravity = videoGravity
        uiView.setPlaying(isPlaying)
    }

    static func dismantleUIView(_ uiView: PlayerContainerView, coordinator: ()) {
        uiView.tearDown()
    }
}

/// Hosts an `AVPlayerLayer` and an `AVPlayerLooper` for seamless repeats.
final class PlayerContainerView: UIView {
    private var player: AVQueuePlayer?
    private var looper: AVPlayerLooper?
    private let playerLayer = AVPlayerLayer()
    private(set) var currentURL: URL?

    var videoGravity: AVLayerVideoGravity = .resizeAspectFill {
        didSet { playerLayer.videoGravity = videoGravity }
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .clear
        playerLayer.videoGravity = videoGravity
        layer.addSublayer(playerLayer)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) { fatalError() }

    override func layoutSubviews() {
        super.layoutSubviews()
        playerLayer.frame = bounds
    }

    func load(url: URL) {
        tearDown()
        currentURL = url

        let item = AVPlayerItem(url: url)
        let queue = AVQueuePlayer(playerItem: item)
        queue.isMuted = true
        queue.actionAtItemEnd = .none

        player = queue
        looper = AVPlayerLooper(player: queue, templateItem: item)
        playerLayer.player = queue
    }

    func setPlaying(_ playing: Bool) {
        guard let player else { return }
        if playing {
            player.play()
        } else {
            player.pause()
        }
    }

    func tearDown() {
        player?.pause()
        looper?.disableLooping()
        looper = nil
        playerLayer.player = nil
        player = nil
        currentURL = nil
    }
}
