//
//  YouScreen.swift
//  Youtube
//
//  You tab — pixel-matched to Figma node 2105:683 (iPhone 15, 393pt).
//  Icons sit in 24×24 frames with Figma glyph insets (not stretched to fill).
//

import SwiftUI

struct YouScreen: View {
    @Environment(AppRouter.self) private var router

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                profileHeader
                    .padding(.top, 10)

                historyShelf
                    .padding(.top, 20)

                playlistsShelf
                    .padding(.top, 30)

                menuList
                    .padding(.top, 46)

                premiumRow
                    .padding(.top, 22)
            }
        }
        .scrollIndicators(.hidden)
        .collapsingTopHeader {
            topNav
        }
    }

    // MARK: - Top Nav (Figma: px 16, pt 7 / pb 8, right icons gap 19)

    private var topNav: some View {
        HStack(alignment: .center) {
            accountsChip

            Spacer(minLength: 12)

            HStack(spacing: 19) {
                navIcon("youBell") { router.path.append(.notifications) }
                navIcon("youSearch") { router.path.append(.search) }
                navIcon("youSettings") { router.path.append(.settings) }
            }
            .padding(.horizontal, 2)
        }
        .padding(.horizontal, Theme.Layout.youHorizontalPadding)
        .padding(.top, 7)
        .padding(.bottom, 8)
        .frame(maxWidth: .infinity)
        .background(Theme.Palette.chrome.ignoresSafeArea(edges: .top))
    }

    private var accountsChip: some View {
        HStack(spacing: 10) {
            Text("Accounts")
                .font(.system(size: 15, weight: .medium))
                .tracking(-0.6)
                .foregroundStyle(.white)
            // 16×16 chevron frame from Figma Frame 34
            Image("youChevronDown")
                .resizable()
                .interpolation(.high)
                .scaledToFit()
                .frame(width: 16, height: 16)
        }
        .padding(.horizontal, 17)
        .padding(.vertical, 11)
        .overlay(
            Capsule()
                .strokeBorder(Theme.You.chipBorder, lineWidth: 1)
        )
    }

    /// 24×24 hit target — asset already includes Figma glyph inset.
    private func navIcon(_ name: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(name)
                .resizable()
                .interpolation(.high)
                .frame(width: 24, height: 24)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }

    // MARK: - Profile

    private var profileHeader: some View {
        HStack(alignment: .center, spacing: 16) {
            ProfileAvatar(size: 72)

            VStack(alignment: .leading, spacing: 6) {
                Text("Vikas Raj Yadav")
                    .font(.system(size: 25, weight: .medium))
                    .tracking(0.25)
                    .foregroundStyle(.white)
                    .lineLimit(1)

                HStack(spacing: 10) {
                    Text("@imvikasraj")
                        .font(.system(size: 11, weight: .medium))
                        .tracking(0.33)

                    Circle()
                        .fill(Theme.You.secondaryText)
                        .frame(width: 2, height: 2)

                    HStack(spacing: 1) {
                        Text("View channel")
                            .font(.system(size: 11, weight: .medium))
                            .tracking(0.33)
                        Image("youChevronSm")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 16, height: 16)
                            .rotationEffect(.degrees(-90))
                    }
                }
                .foregroundStyle(Theme.You.secondaryText)
            }

            Spacer(minLength: 0)
        }
        .padding(.horizontal, Theme.Layout.youHorizontalPadding)
    }

    // MARK: - History

    private var historyVideos: [FeedVideo] {
        Array(FeedVideo.portfolio.prefix(4))
    }

    private var historyShelf: some View {
        VStack(alignment: .leading, spacing: 8) {
            shelfHeader("History", showsAdd: false)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(alignment: .top, spacing: 16) {
                    ForEach(historyVideos) { video in
                        historyCard(video)
                    }
                }
                .padding(.horizontal, Theme.Layout.youHorizontalPadding)
            }
        }
    }

    private func historyCard(_ video: FeedVideo) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            ZStack(alignment: .bottom) {
                FeedVideoThumb(url: video.videoURL, cornerRadius: 6)
                Rectangle()
                    .fill(Theme.You.progress)
                    .frame(height: 3)
            }
            .frame(width: 144, height: 81)
            .clipShape(RoundedRectangle(cornerRadius: 6, style: .continuous))

            VStack(alignment: .leading, spacing: 1) {
                HStack(alignment: .top, spacing: 4) {
                    Text(video.title)
                        .font(.system(size: 13, weight: .medium))
                        .tracking(0.13)
                        .foregroundStyle(Theme.You.primaryText)
                        .lineLimit(2)
                        .frame(maxWidth: .infinity, alignment: .topLeading)

                    // Figma: 16×16 more, top-aligned with title
                    Image("youMore")
                        .resizable()
                        .interpolation(.high)
                        .frame(width: 16, height: 16)
                }
                .frame(width: 144, height: 32, alignment: .top)

                Text(video.channel.uppercased())
                    .font(.system(size: 12, weight: .regular))
                    .foregroundStyle(Theme.You.secondaryText)
                    .lineLimit(1)
            }
        }
        .frame(width: 144)
    }

    // MARK: - Playlists

    private var playlistItems: [(title: String, subtitle: String, video: FeedVideo)] {
        let videos = FeedVideo.portfolio
        guard videos.count >= 3 else { return [] }
        return [
            ("Liked videos", "Private", videos[0]),
            ("Watch later", "Private", videos[2]),
            ("Motion reel", "Public", videos[4]),
        ]
    }

    private var playlistsShelf: some View {
        VStack(alignment: .leading, spacing: 4) {
            shelfHeader("Playlists", showsAdd: true)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(alignment: .top, spacing: 16) {
                    ForEach(Array(playlistItems.enumerated()), id: \.offset) { _, item in
                        playlistCard(title: item.title, subtitle: item.subtitle, video: item.video)
                    }
                }
                .padding(.horizontal, Theme.Layout.youHorizontalPadding)
            }
        }
    }

    private func playlistCard(title: String, subtitle: String, video: FeedVideo) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            ZStack(alignment: .top) {
                RoundedRectangle(cornerRadius: 11, style: .continuous)
                    .fill(Theme.You.playlistBack)
                    .frame(width: 136, height: 73)
                FeedVideoThumb(url: video.videoURL, cornerRadius: 6)
                    .frame(width: 144, height: 81)
                    .padding(.top, 6)
            }
            .frame(width: 144, height: 87)
            .clipped()

            HStack(alignment: .top, spacing: 4) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.system(size: 13, weight: .medium))
                        .tracking(0.13)
                        .foregroundStyle(Theme.You.primaryText)
                        .lineLimit(1)
                    Text(subtitle)
                        .font(.system(size: 12, weight: .regular))
                        .foregroundStyle(Theme.You.secondaryText)
                        .lineLimit(1)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                Image("youPlaylistMore")
                    .resizable()
                    .interpolation(.high)
                    .frame(width: 16, height: 16)
            }
            .frame(width: 144, height: 32, alignment: .top)
        }
        .frame(width: 144, height: 128, alignment: .top)
    }

    private func shelfHeader(_ title: String, showsAdd: Bool) -> some View {
        HStack(alignment: .center, spacing: 0) {
            HStack(alignment: .center, spacing: 4) {
                Text(title)
                    .font(.system(size: 18, weight: .semibold))
                    .tracking(-0.18)
                    .foregroundStyle(.white)
                // Figma: 16×16 down-chevron rotated −90° → points right
                Image("youChevron")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 16, height: 16)
                    .rotationEffect(.degrees(-90))
            }

            Spacer(minLength: 8)

            if showsAdd {
                // Figma: 32×32 tap target, plus drawn ~19×2 centered
                Image(systemName: "plus")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundStyle(Theme.You.icon)
                    .frame(width: 32, height: 32)
            }
        }
        .padding(.leading, Theme.Layout.youHorizontalPadding)
        .padding(.trailing, showsAdd ? 20 : Theme.Layout.youHorizontalPadding)
        .frame(height: 40)
    }

    // MARK: - Menu list
    // Figma: each row is icon (24) + 16 gap + label, vertically centered.

    private var menuList: some View {
        VStack(alignment: .leading, spacing: 24) {
            menuRow(icon: "youYourVideos", title: "Your videos")
            menuRow(
                icon: "youDownloads",
                title: "Downloads",
                subtitle: "35 new videos"
            )
            menuRow(icon: "youMovies", title: "Movies & TV")
            menuRow(icon: "youCourses", title: "Courses")
            menuRow(icon: "youClips", title: "Clips")
            menuRow(icon: "youBadges", title: "Badges")
        }
        .padding(.horizontal, Theme.Layout.youHorizontalPadding)
    }

    private func menuRow(icon: String, title: String, subtitle: String? = nil) -> some View {
        HStack(alignment: .center, spacing: 16) {
            Image(icon)
                .resizable()
                .interpolation(.high)
                // Asset is already a 24×24 canvas with correct glyph inset.
                .frame(width: 24, height: 24)

            if let subtitle {
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.system(size: 15, weight: .medium))
                        .foregroundStyle(Theme.You.primaryText)
                    Text(subtitle)
                        .font(.system(size: 12, weight: .medium))
                        .tracking(0.36)
                        .foregroundStyle(Theme.You.secondaryText)
                }
            } else {
                Text(title)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundStyle(Theme.You.primaryText)
            }

            Spacer(minLength: 0)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .contentShape(Rectangle())
    }

    // MARK: - Premium (Figma 2105:1183 — 96pt tall block)
    // Divider + 54pt row (16 padding) + ~42pt empty space below.

    private var premiumRow: some View {
        VStack(alignment: .leading, spacing: 0) {
            Rectangle()
                .fill(Theme.Palette.divider)
                .frame(height: 0.5)

            HStack(alignment: .center, spacing: 17) {
                Image("youPremium")
                    .resizable()
                    .interpolation(.high)
                    .frame(width: 22, height: 22)

                Text("Premium benefits")
                    .font(.system(size: 15, weight: .medium))
                    .foregroundStyle(Theme.You.primaryText)

                Spacer(minLength: 0)
            }
            .padding(16)

            // Figma Frame 62 is 96pt; row is 54pt — keep the remaining gap below.
            Spacer(minLength: 0)
        }
        .frame(height: 96, alignment: .top)
    }
}

#Preview {
    YouScreen()
        .environment(AppRouter())
        .background(Theme.Palette.background)
}
