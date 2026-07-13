//
//  Theme.swift
//  youtubeSplash
//
//  Central palette and layout constants so the YouTube-style chrome
//  stays consistent and adjustable in one place.
//

import SwiftUI

enum Theme {
    /// Colors, matched to the YouTube dark theme.
    enum Palette {
        /// App background behind the feed and splash (YouTube dark ≈ #0F0F0F).
        static let background = Color(red: 0.06, green: 0.06, blue: 0.06)
        /// Nav bar / tab bar surface (top and bottom chrome).
        static let chrome = Color(red: 0.06, green: 0.06, blue: 0.06)
        /// Video thumbnail placeholder.
        static let thumbnail = Color(red: 0.25, green: 0.25, blue: 0.25)
        /// Home-feed video card placeholder (YouTube ≈ #272727).
        static let mediaPlaceholder = Color(red: 0.153, green: 0.153, blue: 0.153)
        /// Secondary metadata text — channel • views • age (YouTube ≈ #AAAAAA).
        static let secondaryText = Color(red: 0.667, green: 0.667, blue: 0.667)
        /// Avatar / metadata skeleton placeholder.
        static let skeleton = Color(red: 0.24, green: 0.24, blue: 0.24)
        /// Unselected filter chip background.
        static let chip = Color(red: 0.17, green: 0.17, blue: 0.17)
        /// Slightly darker avatar circle placeholder.
        static let avatar = Color(red: 0.22, green: 0.22, blue: 0.22)
        /// Hairline divider above the tab bar.
        static let divider = Color(red: 0.24, green: 0.24, blue: 0.24)
    }

    /// Shared layout metrics.
    enum Layout {
        /// Horizontal inset for feed metadata (avatar + title).
        static let feedHorizontalPadding: CGFloat = 12
        /// Standard edge padding for the top nav.
        static let navPadding: CGFloat = 16
    }

    /// Splash timing.
    enum Splash {
        /// How long the Lottie splash plays before revealing the app.
        static let duration: TimeInterval = 2.5
    }

    /// Bottom-tab label font (Figma: SF Pro Regular 9).
    static func tabLabel() -> Font {
        Font.custom("SF Pro", size: 9)
    }
}

extension Color {
    /// Build a color from a 0xRRGGBB hex value.
    init(hex: UInt) {
        self.init(
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255
        )
    }
}
