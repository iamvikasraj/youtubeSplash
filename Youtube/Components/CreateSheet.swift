//
//  CreateSheet.swift
//  Youtube
//
//  Custom create bottom sheet — Figma node 2107:1576.
//  Not the system sheet chrome: olive camera stage + mode tabs.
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
        .padding(.top, 8)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        // Figma: full black canvas behind the olive stage.
        .background(Color.black.ignoresSafeArea())
    }

    // MARK: - Camera stage (Figma Frame 77: #3E533C, 16pt radius)

    private var cameraStage: some View {
        ZStack {
            Color(hex: 0x3E533C)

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
                    .padding(.bottom, 35)
            }

            // Right tool rail — vertically centered in mid area (Figma y≈226)
            HStack {
                Spacer(minLength: 0)
                toolRail
                    .padding(.trailing, 2)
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

    // Figma: labels trailing, icons in #384438 pill (gap 26, py 18, px 15)
    private var toolRail: some View {
        let items: [(String, String)] = [
            ("Flip", "createTool"),
            ("Timer", "createTool"),
            ("Duration", "createTool"),
            ("Effects", "createTool"),
            ("More", "createTool"),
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
                    Image(item.1)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 24, height: 24)
                }
            }
            .padding(.horizontal, 15)
            .padding(.vertical, 18)
            .background(Color(hex: 0x384438), in: Capsule())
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
