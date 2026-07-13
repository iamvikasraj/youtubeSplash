//
//  HomeScreen.swift
//  youtubeSplash
//
//  The Home tab: top nav + filter chips pinned above a scrolling feed.
//  The header slides up out of view when scrolling down and slides back
//  when scrolling up.
//

import SwiftUI

struct HomeScreen: View {
    @Environment(AppRouter.self) private var router

    @State private var headerVisible = true
    @State private var lastOffset: CGFloat = 0
    @State private var headerHeight: CGFloat?
    /// True only while the user's finger is actively dragging the feed.
    @State private var isDragging = false

    var body: some View {
        ScrollView {
            VideoView(filter: router.selectedFilter)
        }
        .safeAreaInset(edge: .top, spacing: 0) {
            header
                .onGeometryChange(for: CGFloat.self) { proxy in
                    proxy.size.height
                } action: { newHeight in
                    if newHeight > 0 { headerHeight = newHeight }
                }
                // Collapse the reserved space to 0 with the content bottom-aligned
                // and clipped, so the header slides up off the top edge (no fade).
                .frame(height: headerVisible ? headerHeight : 0, alignment: .bottom)
                .clipped()
        }
        .onScrollPhaseChange { _, newPhase, _ in
            isDragging = newPhase == .interacting
        }
        .onScrollGeometryChange(for: CGFloat.self) { geometry in
            geometry.contentOffset.y
        } action: { _, newOffset in
            updateHeader(for: newOffset)
        }
        .animation(.easeInOut(duration: 0.22), value: headerVisible)
    }

    private var header: some View {
        VStack(spacing: 0) {
            TopNav()
            FilterBar()
        }
    }

    /// Reveal the header only on a deliberate upward *drag* (or at the very
    /// top); hide it on scroll-down. Reveals are gated on `isDragging` so the
    /// header doesn't pop back when momentum settles or the feed bounces.
    private func updateHeader(for offset: CGFloat) {
        if offset <= 0 {
            headerVisible = true
            lastOffset = offset
            return
        }
        let delta = offset - lastOffset
        guard abs(delta) > 8 else { return }
        if delta > 0 {
            headerVisible = false          // scrolling down — hide (even on momentum)
        } else if isDragging {
            headerVisible = true           // scrolling up under the finger — reveal
        }
        lastOffset = offset
    }
}
