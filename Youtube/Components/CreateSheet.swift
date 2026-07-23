//
//  CreateSheet.swift
//  Youtube
//
//  Full-page create screen — Figma node 2107:1576 (wrapper 2225:31).
//  Presented as a fullScreenCover: #0F0F0F canvas, olive camera stage,
//  mode tabs below.
//

import SwiftUI

private enum CreateMode: String, CaseIterable, Identifiable {
    case video = "Video"
    case short = "Short"
    case live = "Live"
    case post = "Post"

    var id: String { rawValue }
}

struct CreateSheet: View {
    @Environment(\.dismiss) private var dismiss
    @State private var mode: CreateMode = .short

    var body: some View {
        VStack(spacing: 0) {
            cameraStage
            modeTabs
                .padding(.top, 10)
                .padding(.bottom, 8)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        // Full-page canvas (Figma 2225:31): #0F0F0F fills the screen, stage
        // starts at the safe-area top (Figma y 59).
        .background(Theme.Palette.background.ignoresSafeArea())
    }

    // MARK: - Camera stage (Figma Frame 77: #272727, 16pt radius)

    private var cameraStage: some View {
        ZStack {
            Color(hex: 0x272727)

            VStack(spacing: 0) {
                // Drag handle — Figma 361×9 #68776D
                Capsule()
                    .fill(Color(hex: 0x68776D))
                    .frame(width: 361, height: 9)
                    .frame(maxWidth: .infinity)
                    .padding(.top, 16)

                topBar
                    .padding(.top, 11)
                    .padding(.horizontal, 16)

                Spacer(minLength: 0)

                bottomControls
                    .padding(.horizontal, 13)
                    // Figma: record cluster sits 105pt above the stage bottom.
                    .padding(.bottom, 105)
            }

            // Right tool rail — vertically centered in mid area (Figma y≈226)
            HStack {
                Spacer(minLength: 0)
                toolRail
                    .padding(.trailing, 16)
            }
            .padding(.top, 140)
            .frame(maxHeight: .infinity, alignment: .top)
        }
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private var topBar: some View {
        HStack(alignment: .center) {
            Button {
                dismiss()
            } label: {
                ZStack {
                    Circle()
                        .fill(Color(hex: 0x2C322A).opacity(0.5))
                    Image("createClose")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 13, height: 13)
                }
                .frame(width: 40, height: 40)
            }
            .buttonStyle(.plain)

            Spacer(minLength: 0)

            HStack(spacing: 9) {
                Image("createMusic")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 20, height: 20)
                Text("Add sound")
                    .font(.system(size: 14))
                    .foregroundStyle(.white)
            }
            .padding(.horizontal, 15)
            .padding(.vertical, 10)
            .background(Color(hex: 0x384438), in: Capsule())

            Spacer(minLength: 0)

            Image("createSparkle")
                .resizable()
                .interpolation(.high)
                .frame(width: 40, height: 40)
        }
    }

    /// One row of the tool rail: an asset icon, or the "15s" duration label.
    private enum RailGlyph {
        case icon(String)
        case text(String)
    }

    // Figma: labels trailing, distinct glyphs in a 40pt-wide #384438 pill
    // (gap 26, py 18, radius 24). Duration is a "15s" text label, not an icon.
    private var toolRail: some View {
        let items: [(String, RailGlyph)] = [
            ("Flip", .icon("createFlip")),
            ("Timer", .icon("createTimer")),
            ("Duration", .text("15s")),
            ("Effects", .icon("createEffects")),
            ("More", .icon("createMore")),
        ]

        return HStack(alignment: .center, spacing: 8) {
            VStack(alignment: .trailing, spacing: 33) {
                ForEach(items, id: \.0) { item in
                    Text(item.0)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(.white)
                        .frame(width: 59, alignment: .trailing)
                }
            }

            VStack(spacing: 26) {
                ForEach(items, id: \.0) { item in
                    Group {
                        switch item.1 {
                        case .icon(let name):
                            Image(name)
                                .resizable()
                                .scaledToFit()
                        case .text(let label):
                            Text(label)
                                .font(.system(size: 16, weight: .medium))
                                .foregroundStyle(.white)
                                .fixedSize()
                        }
                    }
                    .frame(width: 24, height: 24)
                }
            }
            .frame(width: 40)
            .padding(.vertical, 18)
            .background(Color(hex: 0x384438), in: RoundedRectangle(cornerRadius: 24, style: .continuous))
        }
    }

    private var bottomControls: some View {
        ZStack {
            // Gallery / Add — bottom leading
            VStack(spacing: 8) {
                RoundedRectangle(cornerRadius: 6, style: .continuous)
                    .fill(Color(hex: 0x161927))
                    .overlay {
                        RoundedRectangle(cornerRadius: 6, style: .continuous)
                            .strokeBorder(.white, lineWidth: 1)
                    }
                    .frame(width: 38, height: 38)

                Text("Add")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(.white)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.leading, 4)

            // Record — centered
            Image("createRecord")
                .resizable()
                .interpolation(.high)
                .frame(width: 70, height: 70)
        }
        .frame(height: 70)
    }

    // MARK: - Mode tabs (Video / Short / Live / Post)
    // Figma: Short sits on the horizontal center; Video left, Live/Post right.

    private var modeTabs: some View {
        HStack(spacing: 0) {
            HStack(spacing: 0) {
                modeButton(.video)
            }
            .frame(maxWidth: .infinity, alignment: .trailing)

            modeButton(.short)

            HStack(spacing: 0) {
                modeButton(.live)
                modeButton(.post)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .frame(maxWidth: .infinity)
    }

    private func modeButton(_ item: CreateMode) -> some View {
        let selected = item == mode
        return Button {
            mode = item
        } label: {
            Text(item.rawValue)
                .font(.system(size: 14, weight: .bold))
                .tracking(-0.28)
                .foregroundStyle(selected ? .white : Color(hex: 0x6A6A6A))
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background {
                    if selected {
                        Capsule().fill(Color(hex: 0x333333))
                    }
                }
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    CreateSheet()
        .preferredColorScheme(.dark)
}
