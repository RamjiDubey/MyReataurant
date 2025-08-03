//
//  LottieView.swift
//  MyRestaurant
//
//  Created by RAM JI DUBEY on 02/08/25.
//

import UIKit
import Lottie

final class LottieAnimationView: UIView {

    private var animationView: Lottie.LottieAnimationView?
    private var completion: ((Bool) -> Void)?

    init(completion: ((Bool) -> Void)? = nil) {
        self.completion = completion
        super.init(frame: .zero)

        setupAnimation()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupAnimation() {
           let animView = Lottie.LottieAnimationView(name: LottieType.splashScreen.rawValue)
           animView.contentMode = .scaleAspectFit
           animView.loopMode = .playOnce
           animView.backgroundColor = .white

           animView.pinToEdges(of: self)

           self.animationView = animView

           animView.play { [weak self] finished in
               self?.completion?(finished)
           }
       }
}
