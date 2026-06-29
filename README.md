# YouTube Splash Screen Clone

A SwiftUI-based iOS application that replicates YouTube's splash screen animation and home interface. This project demonstrates custom splash screen implementation using Lottie animations and a modern YouTube-inspired UI layout.

![Demo](https://github.com/Vraj247/youtubeSplash/assets/14306259/b8c6ba85-5da9-4777-afe5-352b3008bd71)

[Twitter Demo](https://x.com/Vraj247/status/1783440981083246637)

## Features

- **Animated Splash Screen**: Smooth Lottie animation displaying the YouTube logo
- **Auto-transition**: Automatically transitions to the main interface after 2.5 seconds
- **Top Navigation Bar**: Includes YouTube logo and action buttons (SharePlay, Notifications, Search)
- **Bottom Tab Navigation**: Five-tab navigation bar (Home, Shorts, Create, Channels, Profile)
- **Video Feed UI**: Scrollable skeleton/placeholder views for video content
- **Dark Theme**: Authentic YouTube dark mode design

## Project Structure

```
youtubeSplash/
├── youtubeSplash.xcodeproj/     # Xcode project configuration
├── youtubeSplash/               # Main source directory
│   ├── youtubeSplashApp.swift   # App entry point
│   ├── ContentView.swift        # Main view with splash logic
│   ├── LottieView.swift         # Lottie animation wrapper
│   ├── TopNav.swift             # Top navigation bar component
│   ├── BottomNav.swift          # Bottom tab bar component
│   ├── VideoView.swift          # Video feed skeleton view
│   ├── HomePage.swift           # Home page view
│   ├── youtube.json             # Lottie animation file
│   ├── Assets.xcassets/         # Images and icons
│   └── Preview Content/         # Preview assets
└── README.md                    # This file
```

## Components Overview

### ContentView
The main container view that manages the splash screen state and transitions. It uses a `@State` variable to toggle between the splash animation and the main interface.

### LottieView
A `UIViewRepresentable` wrapper that bridges UIKit's Lottie animation view with SwiftUI. Supports customizable loop modes and animation speeds.

### TopNav
Displays the YouTube logo and utility icons (SharePlay, notifications, search) in a horizontal layout with proper spacing and styling.

### BottomNav
A five-tab navigation bar featuring:
- Home
- Shorts
- Create (center button with special styling)
- Channels
- Profile (labeled "Viraj")

### VideoView
A scrollable feed showing skeleton/placeholder views for video content, including thumbnail placeholders and metadata sections.

## Requirements

- **iOS**: 15.0+
- **Xcode**: 14.0+
- **Swift**: 5.7+
- **Dependencies**:
  - [Lottie-iOS](https://github.com/airbnb/lottie-ios) - For animation playback

## Installation

1. **Clone the repository**:
   ```bash
   git clone https://github.com/Vraj247/youtubeSplash.git
   cd youtubeSplash
   ```

2. **Open the project in Xcode**:
   ```bash
   open youtubeSplash.xcodeproj
   ```

3. **Install dependencies**:
   - The project uses Swift Package Manager for the Lottie library
   - Dependencies should resolve automatically when you open the project
   - If not, go to `File > Packages > Resolve Package Versions`

4. **Build and run**:
   - Select your target device or simulator
   - Press `Cmd + R` to build and run the app

## Usage

### Running the App
1. Launch the app on your device or simulator
2. The YouTube splash animation will play automatically
3. After 2.5 seconds, the main interface appears with navigation bars
4. Scroll through the video feed placeholders

### Customizing the Splash Screen

To modify the splash animation duration, edit `ContentView.swift`:

```swift
DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) { // Change 2.5 to your desired duration
    withAnimation {
        self.showFirstView = false
    }
}
```

To change animation speed, modify the `animationSpeed` parameter:

```swift
LottieView(name: "youtube", loopmode: .playOnce, animationSpeed: 1.0) // Adjust speed here
```

### Adding Custom Animations

1. Add your `.json` Lottie file to the project
2. Update the animation name in `ContentView.swift`:
   ```swift
   LottieView(name: "your-animation-name", loopmode: .playOnce, animationSpeed: 1)
   ```

## Design Details

### Color Palette
- **Main Background**: RGB(0.11, 0.11, 0.11) - Dark gray
- **Navigation Background**: RGB(0.06, 0.06, 0.06) - Darker gray
- **Placeholder/Skeleton**: RGB(0.24-0.25, 0.24-0.25, 0.24-0.25) - Medium gray
- **Text**: White

### Layout Specifications
- Top navigation height: Auto-sizing with 16pt padding
- Bottom navigation: 5 equal tabs with spacing
- Video thumbnail: 208pt height
- Profile icons: 40×40pt
- Navigation icons: 20×20pt (standard), 30pt (create button)

## Technologies Used

- **SwiftUI**: Modern declarative UI framework
- **Lottie**: Animation library by Airbnb
- **UIViewRepresentable**: Bridge between UIKit and SwiftUI
- **Swift Package Manager**: Dependency management

## Known Limitations

- Video feed displays placeholder/skeleton views only
- Navigation tabs are not functional (no view switching implemented)
- Search, notifications, and other buttons have no actions attached
- No actual video playback functionality

## Future Enhancements

- [ ] Implement actual video data fetching
- [ ] Add tab switching functionality
- [ ] Connect action buttons to respective views
- [ ] Add video playback capability
- [ ] Implement user authentication
- [ ] Add real content loading states

## Author

**Vikas Yadav** ([@Vraj247](https://github.com/Vraj247))

Created on April 20, 2024

## License

This project is for educational and demonstration purposes. YouTube and its assets are property of Google LLC.

## Acknowledgments

- YouTube for design inspiration
- Airbnb for the Lottie animation library
- SwiftUI community for best practices and patterns
