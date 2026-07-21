//
//  CollapsingTopHeader.swift
//  Youtube
//
//  Shared scroll chrome: hide the top header on scroll-down, reveal it
//  again on an upward drag (or when the feed is at the top). Same
//  behaviour as the Home tab.
//

import SwiftUI

extension View {
    /// Pins `header` above a `ScrollView` and collapses it on scroll-down.
    func collapsingTopHeader<Header: View>(
        @ViewBuilder header: @escaping () -> Header
    ) -> some View {
        modifier(CollapsingTopHeaderModifier(header: header))
    }
}

private struct CollapsingTopHeaderModifier<Header: View>: ViewModifier {
    @ViewBuilder var header: () -> Header

    @State private var headerVisible = true
    @State private var lastOffset: CGFloat = 0
    @State private var headerHeight: CGFloat?
    /// True only while the user's finger is actively dragging.
    @State private var isDragging = false

    func body(content: Content) -> some View {
        content
            .safeAreaInset(edge: .top, spacing: 0) {
                header()
                    .onGeometryChange(for: CGFloat.self) { proxy in
                        proxy.size.height
                    } action: { newHeight in
                        if newHeight > 0 { headerHeight = newHeight }
                    }
                    // Collapse reserved space to 0, bottom-aligned + clipped,
                    // so the header slides up off the top edge (no fade).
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

    /// Reveal only on a deliberate upward *drag* (or at the very top);
    /// hide on scroll-down. Reveals are gated on `isDragging` so the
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
            headerVisible = false
        } else if isDragging {
            headerVisible = true
        }
        lastOffset = offset
    }
}
