//
//  BottomNav.swift
//  youtubeSplash
//
//  Created by Vikas Yadav on 21/04/24.
//

import SwiftUI

struct BottomNav: View {
    @Environment(AppRouter.self) private var router

    var body: some View {
        VStack(alignment: .center, spacing: 0) {
            // Top hairline: warm tint over Shorts, neutral divider on feeds.
            Rectangle()
                .fill(router.selectedTab == .shorts
                      ? Color(hex: 0x2C281F)
                      : Theme.Palette.divider)
                .frame(maxWidth: .infinity)
                .frame(height: 0.5)

            HStack(alignment: .center, spacing: 28) {
                tabItem(.home)
                tabItem(.shorts, width: 65)
                createButton
                tabItem(.channels, width: 65)
                tabItem(.you)
            }
            .padding(.top, 5)
        }
        .frame(maxWidth: .infinity, alignment: .center)
        // Subtle blurred material with a light black tint, so the feed/video
        // shows through faintly behind the bar instead of solid chrome.
        .background {
            Rectangle()
                .fill(.ultraThinMaterial)
                .overlay(Color.black.opacity(0.8))
                .ignoresSafeArea(edges: .bottom)
        }
    }

    private func tabItem(_ tab: AppTab, width: CGFloat? = nil) -> some View {
        let isSelected = router.selectedTab == tab
        return Button {
            router.selectedTab = tab
        } label: {
            VStack(alignment: .center, spacing: 2) {
                icon(for: tab, selected: isSelected)
                Text(tab.title)
                    .font(Theme.tabLabel())
                    .foregroundStyle(.white)
            }
            .frame(width: width)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }

    // 24×24 tab icon; filled when selected. The "You" avatar is clipped to a
    // circle with a hairline ring; the other icons render as-is.
    @ViewBuilder
    private func icon(for tab: AppTab, selected: Bool) -> some View {
        let image = Image(selected ? tab.activeIcon : tab.icon)
            .resizable()
            .scaledToFit()
            .frame(width: 24, height: 24)

        if tab == .you {
            image
                .clipShape(Circle())
                .overlay {
                    Circle().strokeBorder(Color(hex: 0xD9D9D9), lineWidth: 0.5)
                }
        } else {
            image
        }
    }

    // Figma: 36pt #494A49 circle with a #D9D9D9 plus (18×2 rounded arms).
    private var createButton: some View {
        Button {
            router.path.append(.create)
        } label: {
            ZStack {
                Circle()
                    .fill(Color(hex: 0x494A49))
                Capsule()
                    .fill(Color(hex: 0xD9D9D9))
                    .frame(width: 2, height: 18)
                Capsule()
                    .fill(Color(hex: 0xD9D9D9))
                    .frame(width: 18, height: 2)
            }
            .frame(width: 36, height: 36)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    BottomNav()
        .environment(AppRouter())
}
