//
//  HomeScreen.swift
//  Youtube
//
//  The Home tab: top nav + filter chips pinned above a scrolling feed.
//  The header slides up out of view when scrolling down and slides back
//  when scrolling up.
//

import SwiftUI

struct HomeScreen: View {
    @Environment(AppRouter.self) private var router

    var body: some View {
        ScrollView {
            VideoView(filter: router.selectedFilter)
        }
        .collapsingTopHeader {
            VStack(spacing: 0) {
                TopNav()
                FilterBar()
            }
        }
    }
}
