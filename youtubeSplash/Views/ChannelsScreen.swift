//
//  ChannelsScreen.swift
//  youtubeSplash
//
//  Subscriptions tab: subscribed-channel avatars, filter chips, a Shorts
//  shelf, and subscription video cards.
//

import SwiftUI

struct ChannelsScreen: View {
    private let channels = ["Gawx Art", "Peter M.", "Dwarke.", "Brando.", "Matti H."]
    private let filters = ["All", "Today", "Videos", "Shorts", "Live", "Podcasts"]
    @State private var selectedFilter = "All"

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                channelStrip
                filterChips
                shortsShelf
                videoCard
            }
            .padding(.vertical, 12)
        }
        .safeAreaInset(edge: .top, spacing: 0) {
            TopNav()
        }
    }

    private var channelStrip: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(alignment: .top, spacing: 18) {
                ForEach(Array(channels.enumerated()), id: \.offset) { index, name in
                    VStack(spacing: 6) {
                        Circle()
                            .fill(Theme.Palette.avatar)
                            .frame(width: 60, height: 60)
                            .overlay(alignment: .bottomTrailing) {
                                if index == 2 {
                                    Circle().fill(.blue).frame(width: 12, height: 12)
                                }
                            }
                        Text(name)
                            .font(.system(size: 12))
                            .foregroundStyle(.white)
                            .lineLimit(1)
                    }
                    .frame(width: 64)
                }
                Text("All")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(.blue)
                    .frame(width: 44, height: 60)
            }
            .padding(.horizontal, 12)
        }
    }

    private var filterChips: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(filters, id: \.self) { filter in
                    let isSelected = filter == selectedFilter
                    Text(filter)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(isSelected ? .black : .white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(isSelected ? Color.white : Theme.Palette.chip, in: Capsule())
                        .onTapGesture { selectedFilter = filter }
                }
            }
            .padding(.horizontal, 12)
        }
    }

    private var shortsShelf: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                Image("shorts")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 22, height: 22)
                Text("Shorts")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(.white)
                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(.white)
                Spacer()
            }
            .padding(.horizontal, 12)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(0 ..< 4, id: \.self) { _ in
                        VStack(alignment: .leading, spacing: 6) {
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Theme.Palette.thumbnail)
                                .frame(width: 160, height: 280)
                            Text("What a relief!! Here comes Cody…")
                                .font(.system(size: 13, weight: .medium))
                                .foregroundStyle(.white)
                                .lineLimit(2)
                            Text("662k views")
                                .font(.system(size: 12))
                                .foregroundStyle(.white.opacity(0.6))
                        }
                        .frame(width: 160)
                    }
                }
                .padding(.horizontal, 12)
            }
        }
    }

    private var videoCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Rectangle()
                .fill(Theme.Palette.thumbnail)
                .aspectRatio(16.0 / 9.0, contentMode: .fit)
            HStack(alignment: .top, spacing: 12) {
                Circle().fill(Theme.Palette.avatar).frame(width: 36, height: 36)
                VStack(alignment: .leading, spacing: 4) {
                    Text("The Best Gaming Headsets: Budget to Best")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(.white)
                        .lineLimit(2)
                    Text("Linus Tech Tips · 1.2M views · 3 days ago")
                        .font(.system(size: 12))
                        .foregroundStyle(.white.opacity(0.6))
                }
                Spacer(minLength: 0)
            }
            .padding(.horizontal, 12)
        }
    }
}
