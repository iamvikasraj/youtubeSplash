//
//  YouScreen.swift
//  youtubeSplash
//
//  Account tab: accounts bar, profile header, History and Playlists
//  shelves, and the library menu list.
//

import SwiftUI

struct YouScreen: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                profileHeader
                historyShelf
                playlistsShelf
                menuList
            }
            .padding(.top, 8)
            .padding(.bottom, 12)
        }
        .safeAreaInset(edge: .top, spacing: 0) {
            accountsBar
        }
    }

    private var accountsBar: some View {
        HStack {
            HStack(spacing: 6) {
                Text("Accounts")
                Image(systemName: "chevron.down")
                    .font(.system(size: 12, weight: .semibold))
            }
            .font(.system(size: 15, weight: .medium))
            .foregroundStyle(.white)
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .overlay(Capsule().stroke(.white.opacity(0.25), lineWidth: 1))

            Spacer()

            HStack(spacing: 22) {
                Image(systemName: "bell")
                    .overlay(alignment: .topTrailing) {
                        Text("2")
                            .font(.system(size: 9, weight: .bold))
                            .foregroundStyle(.white)
                            .padding(4)
                            .background(.red, in: Circle())
                            .offset(x: 8, y: -8)
                    }
                Image(systemName: "magnifyingglass")
                Image(systemName: "gearshape")
            }
            .font(.system(size: 20, weight: .medium))
            .foregroundStyle(.white)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(Theme.Palette.chrome.ignoresSafeArea(edges: .top))
    }

    private var profileHeader: some View {
        HStack(spacing: 16) {
            Circle()
                .fill(Theme.Palette.avatar)
                .frame(width: 72, height: 72)
            VStack(alignment: .leading, spacing: 4) {
                Text("Vikas Raj Yadav")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(.white)
                HStack(spacing: 6) {
                    Text("@imvikasraj")
                    Text("·")
                    Text("View channel")
                    Image(systemName: "chevron.right").font(.system(size: 11))
                }
                .font(.system(size: 14))
                .foregroundStyle(.white.opacity(0.6))
            }
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 16)
    }

    private var historyShelf: some View {
        VStack(alignment: .leading, spacing: 12) {
            shelfHeader("History", showsAdd: false)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(0 ..< 4, id: \.self) { _ in
                        VStack(alignment: .leading, spacing: 6) {
                            Rectangle()
                                .fill(Theme.Palette.thumbnail)
                                .frame(width: 180, height: 101)
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                            Text("ROAST: IND vs ENG — Team India…")
                                .font(.system(size: 13, weight: .medium))
                                .foregroundStyle(.white)
                                .lineLimit(2)
                            Text("The Lallantop")
                                .font(.system(size: 12))
                                .foregroundStyle(.white.opacity(0.6))
                        }
                        .frame(width: 180)
                    }
                }
                .padding(.horizontal, 16)
            }
        }
    }

    private var playlistsShelf: some View {
        VStack(alignment: .leading, spacing: 12) {
            shelfHeader("Playlists", showsAdd: true)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(["Liked videos", "Watch Later", "SwiftUI"], id: \.self) { name in
                        VStack(alignment: .leading, spacing: 6) {
                            Rectangle()
                                .fill(Theme.Palette.thumbnail)
                                .frame(width: 180, height: 101)
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                            Text(name)
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundStyle(.white)
                            Text("Private")
                                .font(.system(size: 12))
                                .foregroundStyle(.white.opacity(0.6))
                        }
                        .frame(width: 180)
                    }
                }
                .padding(.horizontal, 16)
            }
        }
    }

    private var menuList: some View {
        VStack(spacing: 0) {
            menuRow("play.rectangle", "Your videos")
            menuRow("arrow.down.circle", "Downloads", subtitle: "11 new videos")
            menuRow("film", "Films")
        }
    }

    private func shelfHeader(_ title: String, showsAdd: Bool) -> some View {
        HStack(spacing: 8) {
            Text(title)
                .font(.system(size: 20, weight: .bold))
                .foregroundStyle(.white)
            Image(systemName: "chevron.right")
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(.white)
            Spacer()
            if showsAdd {
                Image(systemName: "plus")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundStyle(.white)
            }
        }
        .padding(.horizontal, 16)
    }

    private func menuRow(_ symbol: String, _ title: String, subtitle: String? = nil) -> some View {
        HStack(spacing: 16) {
            Image(systemName: symbol)
                .font(.system(size: 22))
                .frame(width: 28)
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 16))
                if let subtitle {
                    Text(subtitle)
                        .font(.system(size: 13))
                        .foregroundStyle(.white.opacity(0.6))
                }
            }
            Spacer()
        }
        .foregroundStyle(.white)
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
    }
}
