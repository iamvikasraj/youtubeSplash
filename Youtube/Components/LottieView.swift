//
//  LottieView.swift
//  Menu
//
//  Created by Vikas Yadav on 20/04/24.
//

import SwiftUI
import Lottie

struct LottieView:UIViewRepresentable {
    let name: String
    let loopmode: LottieLoopMode
    let animationSpeed: CGFloat
    /// Called when a `.playOnce` animation completes (not on interruption).
    var onFinished: (() -> Void)? = nil
    func makeUIView(context: Context) -> Lottie.LottieAnimationView {
        let animationView = LottieAnimationView (name: name)
        animationView.loopMode = loopmode
        animationView.animationSpeed = animationSpeed
        animationView.play { finished in
            if finished { onFinished?() }
        }
        return animationView

    }
    
    func updateUIView(_ uiView: Lottie.LottieAnimationView, context: Context) {
    
    }
}
