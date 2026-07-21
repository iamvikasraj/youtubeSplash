//
//  TopNav.swift
//  Youtube
//
//  Created by Vikas Yadav on 21/04/24.
//

import SwiftUI

struct TopNav: View {
    @Environment(AppRouter.self) private var router

    var body: some View {
        // Figma row is 44pt (11 + 22 + 11). System safe area handles the
        // status bar — do not recreate the empty top of the artboard frame.
        HStack(alignment: .center) {
            Button {
                router.selectedTab = .home
            } label: {
                HStack(spacing: 4) {
                    Image("youtube")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 28, height: 22)
                    Image("pr")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 66, height: 18)
                }
            }
            .buttonStyle(.plain)

            Spacer(minLength: 12)

            HStack(spacing: 24) {
                // Canonical header icons (Figma) — shared by Home / Subscriptions / You.
                iconButton("youBell", route: .notifications)
                iconButton("youSearch", route: .search)
            }
            .padding(.horizontal, 2)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 11)
        .frame(maxWidth: .infinity)
        .background(Theme.Palette.chrome.ignoresSafeArea(edges: .top))
    }

    private func iconButton(_ image: String, route: AppRoute) -> some View {
        Button {
            router.path.append(route)
        } label: {
            // Assets are 24×24 canvases with Figma glyph insets.
            Image(image)
                .resizable()
                .interpolation(.high)
                .frame(width: 24, height: 24)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    TopNav()
        .environment(AppRouter())
}
