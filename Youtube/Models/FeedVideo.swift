//
//  FeedVideo.swift
//  Youtube
//
//  Portfolio feed data + remote MP4 URLs used for muted looping thumbs
//  across Home, Subscriptions, You, and Shorts.
//

import Foundation

struct FeedVideo: Identifiable, Hashable {
    let id: String
    let title: String
    /// The brand the piece was made for; shown as the channel name.
    let channel: String
    /// Initials drawn in the avatar circle (e.g. "ET", "Z", "in").
    let monogram: String
    /// Brand color for the avatar circle, as 0xRRGGBB.
    let logoHex: UInt
    let views: String
    let age: String
    /// Categories this piece belongs to; the filter chips match against these.
    let tags: [String]
    /// Remote MP4 used for muted looping thumbs / Shorts playback.
    let videoURL: URL

    var metadata: String { "\(channel) · \(views) views · \(age)" }

    /// Unique channels derived from the portfolio (for Subscriptions strip).
    static var channels: [(name: String, monogram: String, logoHex: UInt)] {
        var seen = Set<String>()
        var result: [(String, String, UInt)] = []
        for video in portfolio {
            guard seen.insert(video.channel).inserted else { continue }
            result.append((video.channel, video.monogram, video.logoHex))
        }
        return result
    }

    /// The ordered filter chips shown in the header. "All" always comes first.
    static let filters = ["All", "Motion", "Rive", "AI", "Product", "Onboarding", "SwiftUI"]

    /// Videos matching a filter chip. "All" returns everything.
    static func filtered(by filter: String) -> [FeedVideo] {
        filter == "All" ? portfolio : portfolio.filter { $0.tags.contains(filter) }
    }

    /// Portfolio reel. Add more entries here — just a title + streaming URL.
    static let portfolio: [FeedVideo] = [
        FeedVideo(
            id: "doctor-on-demand",
            title: "Doctor On Demand — product motion",
            channel: "Doctor On Demand",
            monogram: "D",
            logoHex: 0x1FB6AE,
            views: "12K",
            age: "2 weeks ago",
            tags: ["Motion", "Product"],
            videoURL: URL(string: "https://vry.works/assets/video/loop-doctor-on-demand-after.mp4")!
        ),
        FeedVideo(
            id: "linkedin-ai",
            title: "AI Assistant — conversational UI",
            channel: "LinkedIn",
            monogram: "in",
            logoHex: 0x0A66C2,
            views: "31K",
            age: "1 month ago",
            tags: ["AI", "Product"],
            videoURL: URL(string: "https://vry.works/assets/video/Loop%20AI%20Assistant%20(LinkedIn%20Export).mp4")!
        ),
        FeedVideo(
            id: "et-money",
            title: "ET Money — onboarding flow",
            channel: "ET Money",
            monogram: "ET",
            logoHex: 0x00B386,
            views: "9.7K",
            age: "2 months ago",
            tags: ["Onboarding", "Motion"],
            videoURL: URL(string: "https://vry.works/assets/video/et-money-onboarding-tumb.mp4")!
        ),
        FeedVideo(
            id: "bi-india",
            title: "Business Insider India — brand motion",
            channel: "Business Insider",
            monogram: "BI",
            logoHex: 0x1178B3,
            views: "6.2K",
            age: "3 months ago",
            tags: ["Motion"],
            videoURL: URL(string: "https://vry.works/assets/video/bi-india.mp4")!
        ),
        FeedVideo(
            id: "zomato-weather",
            title: "Zomato Weather — Rive concept",
            channel: "Zomato",
            monogram: "Z",
            logoHex: 0xE23744,
            views: "45K",
            age: "4 months ago",
            tags: ["Rive"],
            videoURL: URL(string: "https://vry.works/assets/video/Zomato%20Weather%20concept%20with%20rive%20and%20play.mp4")!
        ),
        FeedVideo(
            id: "contra-balloons",
            title: "Interactive Balloons — Rive × SwiftUI",
            channel: "Contra",
            monogram: "C",
            logoHex: 0x6E56CF,
            views: "18K",
            age: "5 months ago",
            tags: ["Rive", "SwiftUI"],
            videoURL: URL(string: "https://vry.works/assets/video/Interactive%20Balloons%20with%20Rive%20and%20Swiftui%20for%20the%20Contra%20challenge.mp4")!
        ),
        FeedVideo(
            id: "notion-ai",
            title: "Notion AI — Rive prototype",
            channel: "Notion",
            monogram: "N",
            logoHex: 0x2F3437,
            views: "27K",
            age: "6 months ago",
            tags: ["Rive", "AI"],
            videoURL: URL(string: "https://vry.works/assets/video/Notion%20AI%20with%20Rive%20and%20Play.mp4")!
        ),
    ]
}
