//
//  AppRouter.swift
//  Youtube
//
//  Shared navigation state: which bottom tab is active, which modal
//  sheet (if any) is presented, and the selected home-feed filter.
//

import SwiftUI

/// The four routable bottom tabs. The center "+" is a create action,
/// not a tab, so it is intentionally absent here.
enum AppTab: String, CaseIterable, Identifiable {
    case home, shorts, channels, you

    var id: String { rawValue }

    var title: String {
        switch self {
        case .home: return "Home"
        case .shorts: return "Shorts"
        case .channels: return "Subscriptions"
        case .you: return "You"
        }
    }

    /// Asset name for the inactive tab icon.
    var icon: String {
        switch self {
        case .home: return "home"
        case .shorts: return "shorts"
        case .channels: return "subs"
        case .you: return "you"
        }
    }

    /// Asset name for the active (selected) tab icon. Falls back to the
    /// inactive icon where there's no distinct filled variant (the You avatar).
    var activeIcon: String {
        switch self {
        case .home: return "home-active"
        case .shorts: return "shorts-active"
        case .channels: return "subs-active"
        case .you: return "you"
        }
    }
}

/// Pushed page destinations reached from tappable chrome (top nav + create).
enum AppRoute: String, Hashable {
    case search, notifications, shareplay, create, settings

    var title: String {
        switch self {
        case .search: return "Search"
        case .notifications: return "Notifications"
        case .shareplay: return "SharePlay"
        case .create: return "Create"
        case .settings: return "Settings"
        }
    }

    var systemImage: String {
        switch self {
        case .search: return "magnifyingglass"
        case .notifications: return "bell"
        case .shareplay: return "shareplay"
        case .create: return "plus.circle"
        case .settings: return "gearshape"
        }
    }
}

@Observable
final class AppRouter {
    var selectedTab: AppTab = .home
    /// Navigation stack for pushed full-screen pages.
    var path: [AppRoute] = []
    var selectedFilter: String = "All"
    /// Custom create bottom sheet (center "+" on the tab bar).
    var showCreateSheet = false
}
