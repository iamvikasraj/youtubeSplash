//
//  ChannelsScreen.swift
//  Youtube
//
//  Subscriptions tab — matched to Figma node 2105:683:
//  TopNav + channel strip + filter chips, then Shorts shelf + long-form cards.
//

import SwiftUI

struct ChannelsScreen: View {
    private let channels = FeedVideo.channels
    private let filters = FeedVideo.filters
    private let shorts = Array(FeedVideo.portfolio.prefix(3))

    @State private var selectedFilter = "All"

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                shortsShelf
                videoFeed
                    .padding(.top, 12)
            }
        }
        .scrollIndicators(.hidden)
        .collapsingTopHeader {
            header
        }
    }

    // MARK: - Chrome (TopNav + channels + filters)

    private var header: some View {
        // Figma Frame 72: Top Nav → channel strip → chips, 4pt between blocks.
        VStack(spacing: 4) {
            TopNav()
            channelStrip
            filterChips
        }
        .background(Theme.Palette.chrome)
    }

    // Figma: 56pt avatars, 16 gap, 12pt labels; sticky "All" (#00A9FF) on the right.
    private var channelStrip: some View {
        HStack(spacing: 0) {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(alignment: .top, spacing: 16) {
                    ForEach(channels, id: \.name) { channel in
                        channelCell(channel)
                    }
                }
                .padding(.leading, 12)
                .padding(.trailing, 8)
            }

            // Sticky "All" — Figma Frame 70: 48×85, label at y≈20.
            ZStack(alignment: .top) {
                Theme.Palette.chrome
                Text("All")
                    .font(.system(size: 12))
                    .foregroundStyle(Color(hex: 0x00A9FF))
                    .padding(.top, 20)
            }
            .frame(width: 48, height: 85)
        }
        .frame(height: 92)
    }

    private func channelCell(_ channel: (name: String, monogram: String, logoHex: UInt)) -> some View {
        VStack(spacing: 14) {
            Text(channel.monogram)
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(.white)
                .minimumScaleFactor(0.5)
                .lineLimit(1)
                .frame(width: 56, height: 56)
                .background(Color(hex: channel.logoHex), in: Circle())

            Text(channel.name)
                .font(.system(size: 12))
                .tracking(-0.24)
                .foregroundStyle(.white)
                .lineLimit(1)
                .frame(maxWidth: .infinity)
        }
        .frame(width: 56)
    }

    // Figma chips: 8pt radius, px 12 / py 8, gap 10 — no Explore button.
    private var filterChips: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(filters, id: \.self) { filter in
                    let isSelected = filter == selectedFilter
                    Text(filter)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(isSelected ? Color(hex: 0x272727) : .white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(isSelected ? Color.white : Theme.Palette.chip)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                        .contentShape(RoundedRectangle(cornerRadius: 8))
                        .onTapGesture {
                            withAnimation(.easeInOut(duration: 0.2)) {
                                selectedFilter = filter
                            }
                        }
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
        }
        .frame(height: 49)
    }

    // MARK: - Shorts (Figma: 167×278 cards, gap 10, "New" + ⋮)

    private var shortsShelf: some View {
        VStack(alignment: .leading, spacing: 13) {
            HStack(spacing: 12) {
                Image("shorts-logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 32, height: 32)

                HStack(spacing: 5) {
                    Text("Shorts")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundStyle(.white)

                    Image("youChevron")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 16, height: 16)
                        .rotationEffect(.degrees(-90))
                }

                Spacer(minLength: 0)
            }
            .padding(.horizontal, 8)
            .padding(.leading, 12)
            .padding(.vertical, 4)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(shorts) { video in
                        shortCard(video)
                    }
                }
                .padding(.horizontal, 16)
            }
        }
        .padding(.top, 5)
    }

    private func shortCard(_ video: FeedVideo) -> some View {
        ZStack(alignment: .top) {
            FeedVideoThumb(url: video.videoURL)

            HStack(alignment: .top) {
                Text("New")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(.black)
                    .padding(.horizontal, 4)
                    .padding(.vertical, 2)
                    .background(.white, in: RoundedRectangle(cornerRadius: 4))

                Spacer(minLength: 0)

                Image("youMore")
                    .resizable()
                    .interpolation(.high)
                    .frame(width: 16, height: 16)
            }
            .padding(8)
        }
        .frame(width: 167, height: 278)
        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
    }

    // MARK: - Long-form feed (Figma: 221 thumb, 32pt between cards)

    private var videoFeed: some View {
        LazyVStack(spacing: 32) {
            ForEach(FeedVideo.filtered(by: selectedFilter)) { video in
                subscriptionVideoCard(video)
            }
        }
        .animation(.easeInOut(duration: 0.2), value: selectedFilter)
    }

    private func subscriptionVideoCard(_ video: FeedVideo) -> some View {
        VStack(spacing: 0) {
            FeedVideoThumb(url: video.videoURL)
                .frame(height: 221)
                .frame(maxWidth: .infinity)
                .clipped()

            HStack(alignment: .top, spacing: 0) {
                HStack(alignment: .top, spacing: 12) {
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

                        HStack(spacing: 4) {
                            metaText(video.channel)
                            metaDot
                            metaText("\(video.views) views")
                            metaDot
                            metaText(video.age)
                        }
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
    }

    private func metaText(_ text: String) -> some View {
        Text(text)
            .font(.system(size: 12))
            .tracking(0.12)
            .foregroundStyle(Theme.Palette.secondaryText)
            .lineLimit(1)
    }

    private var metaDot: some View {
        Circle()
            .fill(Theme.Palette.secondaryText)
            .frame(width: 2, height: 2)
    }
}

#Preview {
    ChannelsScreen()
        .environment(AppRouter())
        .background(Theme.Palette.background)
}
