//
//  HomeShortsShelf.swift
//  Youtube
//
//  Horizontal Shorts shelf that sits under the home filter chips,
//  matched to the Figma HomePage: section header + two portrait cards.
//

import SwiftUI

struct HomeShortsShelf: View {
    private let sideInset: CGFloat = 12
    private let cardGap: CGFloat = 8
    /// Figma card is 181×270.
    private let aspect: CGFloat = 270.0 / 181.0
    private let shorts = Array(FeedVideo.portfolio.prefix(2))

    /// Full shelf width from layout.
    @State private var shelfWidth: CGFloat = 0

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            header
            cards
        }
        .onGeometryChange(for: CGFloat.self) { proxy in
            proxy.size.width
        } action: { _, width in
            shelfWidth = width
        }
    }

    private var header: some View {
        HStack {
            HStack(spacing: 12) {
                Image("shorts-logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 32, height: 32)

                Text("Shorts")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundStyle(.white)
            }
            .padding(.leading, 8)

            Spacer(minLength: 0)

            Image(systemName: "ellipsis")
                .font(.system(size: 15))
                .rotationEffect(.degrees(90))
                .foregroundStyle(.white)
                .frame(width: 32, height: 32)
        }
        .padding(.horizontal, sideInset)
        .padding(.vertical, 4)
    }

    private var cards: some View {
        let width = cardWidth
        let height = width * aspect

        return HStack(spacing: cardGap) {
            ForEach(shorts) { video in
                shortCard(video)
                    .frame(width: width, height: height)
            }
        }
        .padding(.horizontal, sideInset)
    }

    /// `(shelfWidth − 12 − 12 − 8) / 2`
    private var cardWidth: CGFloat {
        guard shelfWidth > sideInset * 2 + cardGap else { return 0 }
        return (shelfWidth - sideInset * 2 - cardGap) / 2
    }

    // Figma: portrait card, 8pt radius, "New" + ⋮ inset by 8.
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

                Image(systemName: "ellipsis")
                    .font(.system(size: 12, weight: .semibold))
                    .rotationEffect(.degrees(90))
                    .foregroundStyle(.white)
                    .frame(width: 16, height: 16)
            }
            .padding(8)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}

#Preview {
    ScrollView {
        HomeShortsShelf()
    }
    .background(Theme.Palette.background)
}
