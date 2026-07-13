//
//  ShortInfoView.swift
//  youtubeSplash
//
//  The left-side info block on a Short. Only the @handle and title are
//  guaranteed; everything else is optional:
//   • searchSuggestion — a "Search …" chip above the channel row
//   • music            — an "original audio" chip below the title
//   • #hashtags in the title are rendered bold automatically
//   • quotes are just part of the title string (include them or not)
//

import SwiftUI

struct ShortInfoView: View {
    let handle: String
    let title: String
    var music: String? = nil
    var searchSuggestion: String? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            if let searchSuggestion {
                chip(icon: "shortsSearch", iconSize: CGSize(width: 13, height: 13)) {
                    Text("Search “\(searchSuggestion)”")
                }
            }

            VStack(alignment: .leading, spacing: 8) {
                HStack(spacing: 8) {
                    Circle()
                        .fill(Theme.Palette.avatar)
                        .frame(width: 32, height: 32)
                    Text(handle)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(.white)
                    Text("Subscribe")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(Theme.Palette.background)
                        .frame(width: 84, height: 32)
                        .background(.white, in: Capsule())
                }

                titleText
            }

            if let music {
                chip(icon: "shortsMusic", iconSize: CGSize(width: 10, height: 12)) {
                    Text(music)
                }
            }
        }
        // Figma "Text Layout" is 301pt wide, clearing the action rail.
        .frame(maxWidth: 301, alignment: .leading)
    }

    /// Title with `#hashtags` bolded. Quotes, if any, are part of `title`.
    private var titleText: some View {
        var attributed = AttributedString()
        for (index, word) in title.split(separator: " ", omittingEmptySubsequences: false).enumerated() {
            var piece = AttributedString((index == 0 ? "" : " ") + String(word))
            piece.font = .system(size: 14, weight: word.hasPrefix("#") ? .bold : .regular)
            attributed.append(piece)
        }
        return Text(attributed)
            .tracking(-0.14)
            .foregroundColor(.white)
            .lineLimit(1)
            .truncationMode(.tail)
    }

    /// Pill used by the search-suggestion and music chips.
    private func chip<Content: View>(
        icon: String,
        iconSize: CGSize,
        @ViewBuilder text: () -> Content
    ) -> some View {
        HStack(spacing: 5) {
            Image(icon)
                .renderingMode(.template)
                .resizable()
                .scaledToFit()
                .frame(width: iconSize.width, height: iconSize.height)
                .foregroundStyle(.white)
            text()
                .font(.system(size: 12))
                .foregroundStyle(.white)
                .lineLimit(1)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 5)
        .background(Color.white.opacity(0.17), in: Capsule())
    }
}
