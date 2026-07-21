//
//  ProfileAvatar.swift
//  Youtube
//
//  Remote profile photo for the You tab + bottom-nav You icon.
//

import SwiftUI

enum ProfilePhoto {
    static let url = URL(
        string: "https://media.licdn.com/dms/image/v2/D5603AQHmVB2md2upLA/profile-displayphoto-crop_800_800/B56ZxfmU9KIQAI-/0/1771130409963?e=1785974400&v=beta&t=rEo36CmquZwIq3zIpbHG3WweTAruNVZhBD30C8A8P00"
    )!
}

struct ProfileAvatar: View {
    var size: CGFloat
    /// Hairline ring (bottom-nav You icon).
    var showsBorder: Bool = false

    var body: some View {
        AsyncImage(url: ProfilePhoto.url) { phase in
            switch phase {
            case .success(let image):
                // Size from the frame only — never the remote image's intrinsic size.
                Color.clear
                    .overlay {
                        image
                            .resizable()
                            .scaledToFill()
                    }
            case .failure:
                Image("youAvatar")
                    .resizable()
                    .scaledToFill()
            case .empty:
                Theme.Palette.avatar
            @unknown default:
                Theme.Palette.avatar
            }
        }
        .frame(width: size, height: size)
        .clipped()
        .clipShape(Circle())
        .overlay {
            if showsBorder {
                Circle().strokeBorder(Color(hex: 0xD9D9D9), lineWidth: 0.5)
            }
        }
    }
}
