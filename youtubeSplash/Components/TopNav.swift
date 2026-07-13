//
//  TopNav.swift
//  youtubeSplash
//
//  Created by Vikas Yadav on 21/04/24.
//

import SwiftUI

struct TopNav: View {
    @Environment(AppRouter.self) private var router

    var body: some View {
        VStack(spacing: 0) {
            HStack(alignment: .center) {
                // Tapping the logo returns to the Home tab.
                Button {
                    router.selectedTab = .home
                } label: {
                    HStack(spacing: 4) {
                        Image("youtube")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 28, height: 20)
                        Image("pr")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 66, height: 18)
                    }
                }
                .buttonStyle(.plain)

                Spacer(minLength: 12)

                HStack(spacing: 22) {
                    iconButton("shareplay", route: .shareplay)
                    iconButton("notification", route: .notifications)
                    iconButton("Search", route: .search)
                }
            }
            .padding(Theme.Layout.navPadding)
            .frame(maxWidth: .infinity)
        }
        .background(Theme.Palette.chrome.ignoresSafeArea(edges: .top))
    }

    private func iconButton(_ image: String, route: AppRoute) -> some View {
        Button {
            router.path.append(route)
        } label: {
            Image(image)
                .resizable()
                .scaledToFit()
                .frame(width: 22, height: 22)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    TopNav()
        .environment(AppRouter())
}
