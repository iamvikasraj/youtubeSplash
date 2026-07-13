//
//  ShortsScreen.swift
//  youtubeSplash
//
//  TikTok-style vertical paging Shorts feed, matched to the Figma spec:
//  full-bleed page, right-side action rail, bottom channel/title/music
//  chrome, a red→pink progress scrubber, and sticky top controls.
//

import SwiftUI

struct ShortsScreen: View {
    private let shorts = ShortItem.samples
    @State private var currentID: ShortItem.ID?
    @State private var isScrolling = false

    var body: some View {
        ZStack(alignment: .top) {
            ScrollView(.vertical) {
                LazyVStack(spacing: 0) {
                    ForEach(shorts) { short in
                        ShortPage(short: short,
                                  isActive: short.id == currentID,
                                  isScrolling: isScrolling)
                            .containerRelativeFrame([.horizontal, .vertical])
                    }
                }
                .scrollTargetLayout()
            }
            .scrollTargetBehavior(.paging)
            .scrollPosition(id: $currentID)
            .onScrollPhaseChange { _, phase in
                isScrolling = phase != .idle
            }
            .scrollIndicators(.hidden)
            // Full-bleed behind the status bar; respect the bottom (tab bar).
            .ignoresSafeArea(edges: .top)
            .background(ShortStyle.surface)

            // Sticky search / more controls, just below the Dynamic Island.
            topControls
        }
        .onAppear {
            // Make the first short active so its playback starts.
            if currentID == nil { currentID = shorts.first?.id }
        }
    }

    private var topControls: some View {
        HStack {
            Spacer()
            HStack(spacing: 24) {
                icon("shortsSearch")
                icon("shortsMore")
            }
        }
        .padding(.horizontal, 18)
        .padding(.top, 12)
    }

    private func icon(_ name: String) -> some View {
        Image(name)
            .renderingMode(.template)
            .resizable()
            .scaledToFit()
            .frame(width: 22, height: 22)
            .foregroundStyle(.white)
            // Each icon scales down + fades out while scrolling around its own
            // center (not the group's), and snaps back quickly when settled.
            .scaleEffect(isScrolling ? 0.85 : 1)
            .opacity(isScrolling ? 0 : 1)
            .animation(.easeInOut(duration: 0.15), value: isScrolling)
    }
}

// MARK: - Model

private struct ShortItem: Identifiable {
    let id = UUID()
    let handle: String
    let title: String
    var music: String? = nil            // optional "original audio" chip
    var searchSuggestion: String? = nil // optional "Search …" chip above the row
    let likes: String
    let comments: String
    let remixes: String
    let gradient: [Color]

    static let samples: [ShortItem] = [
        // Has music, no search chip.
        ShortItem(handle: "@Wrestlingvaulrshort",
                  title: "“Japan Hotel Room Was Too Small” - Big Show",
                  music: "Such a Whore (Instrumental) · JVLA",
                  likes: "14k", comments: "41", remixes: "1.2k",
                  gradient: [Color(red: 0.20, green: 0.15, blue: 0.28), ShortStyle.surface]),
        // Search suggestion chip, no music.
        ShortItem(handle: "@LoveCricket",
                  title: "“Do you want to talk about Virat?”",
                  searchSuggestion: "jaspreet singh jassi",
                  likes: "8.2k", comments: "126", remixes: "340",
                  gradient: [Color(red: 0.10, green: 0.18, blue: 0.26), ShortStyle.surface]),
        // Hashtag (bolded) + music.
        ShortItem(handle: "@InsightsByApoorv",
                  title: "When a $200 Billion Man Feels Poor #Reliance",
                  music: "yeah sure · trending",
                  likes: "212k", comments: "3.4k", remixes: "5.6k",
                  gradient: [Color(red: 0.24, green: 0.14, blue: 0.10), ShortStyle.surface]),
        // Minimal — only @handle and title.
        ShortItem(handle: "@RahmanFacts",
                  title: "Drunk Guitarist Misbehaved With A.R. Rahman",
                  likes: "57k", comments: "902", remixes: "88",
                  gradient: [Color(red: 0.12, green: 0.20, blue: 0.16), ShortStyle.surface]),
    ]
}

// MARK: - Style tokens (from the Figma spec)

private enum ShortStyle {
    static let surface = Color(red: 0.06, green: 0.06, blue: 0.06)          // #0F0F0F
    static let scrubberTrack = Color(red: 0.282, green: 0.275, blue: 0.271) // #484645
    static let scrubberFill = LinearGradient(
        colors: [Color(red: 1, green: 0, blue: 0.137), Color(red: 1, green: 0, blue: 0.486)],
        startPoint: .leading, endPoint: .trailing) // #FF0023 → #FF007C
}

// MARK: - Page

private struct ShortPage: View {
    let short: ShortItem
    /// True only for the short currently scrolled into view.
    let isActive: Bool
    /// True while the feed is being scrolled between shorts.
    let isScrolling: Bool

    /// Simulated playback position (0...1) driving the scrubber.
    @State private var progress: CGFloat = 0
    private let duration: Double = 15

    var body: some View {
        ZStack(alignment: .bottom) {
            LinearGradient(colors: short.gradient, startPoint: .top, endPoint: .bottom)

            VStack(spacing: 0) {
                HStack(alignment: .bottom, spacing: 8) {
                    ShortInfoView(
                        handle: short.handle,
                        title: short.title,
                        music: short.music,
                        searchSuggestion: short.searchSuggestion
                    )
                    Spacer(minLength: 0)
                    actionRail
                }
                .padding(.leading, 16)
                .padding(.trailing, 14)
                .padding(.bottom, 18)

                progressBar
                    // Flush to the bottom, directly above the tab bar.
                    // Show only on the visible short, and hide while scrolling.
                    .opacity(isActive && !isScrolling ? 1 : 0)
                    .animation(.easeInOut(duration: 0.2), value: isScrolling)
            }
        }
        .clipped()
        .onAppear { if isActive { startPlayback() } }
        .onChange(of: isActive) { _, active in
            active ? startPlayback() : resetPlayback()
        }
    }

    /// Restart the scrubber from 0 and play through, looping — used when the
    /// short becomes the visible one.
    private func startPlayback() {
        resetPlayback()
        withAnimation(.linear(duration: duration).repeatForever(autoreverses: false)) {
            progress = 1
        }
    }

    /// Snap the scrubber back to the start with no animation.
    private func resetPlayback() {
        var transaction = Transaction()
        transaction.disablesAnimations = true
        withTransaction(transaction) { progress = 0 }
    }

    // MARK: Action rail

    private var actionRail: some View {
        VStack(spacing: 19) {
            railItem("shortsLike", short.likes)
            railItem("shortsComment", short.comments)
            railItem("shortsShare", "Share")
            railItem("shortsRemix", short.remixes)
            RoundedRectangle(cornerRadius: 8)
                .fill(ShortStyle.surface)
                .frame(width: 30, height: 30)
                .overlay(RoundedRectangle(cornerRadius: 8).stroke(.white, lineWidth: 2))
        }
        .frame(width: 35)
    }

    private func railItem(_ icon: String, _ label: String) -> some View {
        VStack(spacing: 3) {
            Image(icon)
                .renderingMode(.template)
                .resizable()
                .scaledToFit()
                .frame(width: 24, height: 24)
                .foregroundStyle(.white)
            Text(label)
                .font(.system(size: 12, weight: .medium))
                .foregroundStyle(.white)
                .lineLimit(1)
                .fixedSize(horizontal: true, vertical: false)
        }
    }

    // MARK: Progress scrubber

    private var progressBar: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Rectangle().fill(ShortStyle.scrubberTrack)
                ShortStyle.scrubberFill
                    .frame(width: max(0, geo.size.width * progress))
            }
        }
        .frame(height: 3)
    }
}
