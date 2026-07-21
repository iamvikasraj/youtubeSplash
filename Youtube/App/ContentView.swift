import SwiftUI

struct ContentView: View {
    @State private var router = AppRouter()
    @State private var topInset: CGFloat = 0

    var body: some View {
        ZStack {
            // App background (fills the whole screen)
            Theme.Palette.background
                .ignoresSafeArea()

            // Splash screen removed for now — launch straight into the app.
            rootView
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        // Measure the real top safe-area inset from a layer that respects it
        // (an ignoresSafeArea reader would report 0).
        .background {
            GeometryReader { proxy in
                Color.clear
                    .onAppear { topInset = proxy.safeAreaInsets.top }
                    .onChange(of: proxy.safeAreaInsets.top) { _, new in topInset = new }
            }
        }
        // Solid chrome behind the status bar / Dynamic Island, drawn above all
        // content so the scrolling feed never shows through there. It stays put
        // while the header slides up beneath it. Shorts is full-bleed video, so
        // it opts out and runs edge-to-edge behind the Dynamic Island.
        .overlay(alignment: .top) {
            if router.selectedTab != .shorts {
                Theme.Palette.chrome
                    .frame(height: topInset)
                    .frame(maxWidth: .infinity)
                    .ignoresSafeArea(edges: .top)
            }
        }
    }

    // The routed app: current tab's screen with the bottom nav pinned as a
    // safe-area inset, inside a navigation stack so chrome taps push full pages.
    private var rootView: some View {
        @Bindable var router = router
        return NavigationStack(path: $router.path) {
            ZStack {
                Group {
                    switch router.selectedTab {
                    case .home: HomeScreen()
                    case .shorts: ShortsScreen()
                    case .channels: ChannelsScreen()
                    case .you: YouScreen()
                    }
                }
                // Identity change so the tab transition runs on every switch.
                .id(router.selectedTab)
                // Slight upward settle — like the page scrolls up into place.
                // Offset only (no crossfade).
                .transition(
                    .asymmetric(
                        insertion: .offset(y: 18),
                        removal: .identity
                    )
                )
            }
            .animation(.easeOut(duration: 0.18), value: router.selectedTab)
            // Explicit dark backing so no system-light surface leaks through a
            // tab screen where its content doesn't cover.
            .background(Theme.Palette.background.ignoresSafeArea())
            .safeAreaInset(edge: .bottom, spacing: 0) {
                BottomNav()
            }
            .toolbar(.hidden, for: .navigationBar)
            .navigationDestination(for: AppRoute.self) { route in
                RouteView(route: route)
            }
        }
        .environment(router)
        .sheet(isPresented: $router.showCreateSheet) {
            CreateSheet()
                // Custom Figma sheet — pure black canvas, no system grabber.
                .presentationDetents([.large])
                .presentationDragIndicator(.hidden)
                .presentationCornerRadius(0)
                .presentationBackground(Color.black)
        }
    }
}

#Preview {
    ContentView()
}
