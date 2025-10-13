//
//  TopNav.swift
//  youtubeSplash
//
//  Created by Vikas Yadav on 21/04/24.
//

import SwiftUI

struct TopNav: View {
    var body: some View {
        VStack(spacing: 0) {
            HStack(alignment: .center) {
                HStack(spacing: 4) {
                    Image("youtube")
                        .foregroundColor(.white)
                        .frame(width: 28, height: 20)
                    Image("pr")
                        .foregroundStyle(.white)
                        .frame(width: 66, height: 18)
                }
                Spacer()
                HStack(spacing: 24) {
                    Image("shareplay")
                        .foregroundColor(.white)
                        .frame(width: 20, height: 20)
                    Image("notification")
                        .foregroundColor(.white)
                        .frame(width: 20, height: 20)
                    Image("Search")
                        .foregroundColor(.white)
                        .frame(width: 20, height: 20)
                }
            }
            .padding(16)
            .frame(maxWidth: .infinity)
            // Optionally add more content here (e.g., filters)
        }
        .background(Color(red: 0.06, green: 0.06, blue: 0.06).ignoresSafeArea(edges: .top))
    }
}

#Preview {
    TopNav()
}
