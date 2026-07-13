//
//  FilterBar.swift
//  youtubeSplash
//
//  Horizontally-scrolling category chips shown under the top nav,
//  mirroring YouTube's home feed filters.
//

import SwiftUI

struct FilterBar: View {
    @Environment(AppRouter.self) private var router

    private let filters = FeedVideo.filters

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                // Explore / compass button, pinned at the start.
                // Figma: 42×32 chip, 4pt radius, centered 20×20 icon.
                Image("explore")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 20, height: 20)
                    .frame(width: 42, height: 32)
                    .background(Theme.Palette.chip)
                    .clipShape(RoundedRectangle(cornerRadius: 4))

                ForEach(filters, id: \.self) { filter in
                    let isSelected = filter == router.selectedFilter
                    Text(filter)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(isSelected ? .black : .white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(isSelected ? Color.white : Theme.Palette.chip)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                        .contentShape(RoundedRectangle(cornerRadius: 8))
                        .onTapGesture {
                            withAnimation(.easeInOut(duration: 0.2)) {
                                router.selectedFilter = filter
                            }
                        }
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
        }
        .background(Theme.Palette.chrome)
    }
}

#Preview {
    FilterBar()
        .environment(AppRouter())
        .background(Theme.Palette.chrome)
}
