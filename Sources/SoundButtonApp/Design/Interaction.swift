import SwiftUI
import UIKit

// MARK: - Press feedback modifier (tactile press state, no layout shift)

struct PressGestureModifier: ViewModifier {
    let onPress: () -> Void
    let onRelease: () -> Void

    func body(content: Content) -> some View {
        content.gesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in onPress() }
                .onEnded { _ in onRelease() }
        )
    }
}

extension View {
    func onPress(perform: @escaping () -> Void, onRelease: @escaping () -> Void) -> some View {
        modifier(PressGestureModifier(onPress: perform, onRelease: onRelease))
    }
}

// MARK: - Haptics

enum Haptics {
    static func tap(_ style: UIImpactFeedbackGenerator.Style = .light) {
        UIImpactFeedbackGenerator(style: style).impactOccurred()
    }
}
