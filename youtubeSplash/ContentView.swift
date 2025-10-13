import SwiftUI

struct ContentView: View {
    @State private var showFirstView = true

    var body: some View {
        ZStack {
            // App background (fills the whole screen)
            Color(red: 0.11, green: 0.11, blue: 0.11)
                .ignoresSafeArea() // ensures background covers full screen

            if showFirstView {
                LottieView(name: "youtube", loopmode: .playOnce, animationSpeed: 1)
                    .scaleEffect(0.4)
                    .onAppear {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                            withAnimation {
                                self.showFirstView = false
                            }
                        }
                    }
            } else {
                VStack(spacing: 0) {
                    TopNav()

                    // Put main content in a ScrollView (if needed) so TopNav behaves like a top bar
                    ScrollView {
                        VideoView()
                            .frame(maxWidth: .infinity, maxHeight: .infinity) // adapt based on VideoView content
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)

                    BottomNav()
                }
                
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    ContentView()
}
