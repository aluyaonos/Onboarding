import SwiftUI
import SwiftData
import PhosphorSwift

enum AppScreen {
    case goalSelection
    case aboutYou
}

struct ContentView: View {

    @State private var activeScreen: AppScreen = .goalSelection
    @State private var floodOffset: CGFloat = UIScreen.main.bounds.height * 0.6 + 180
    @State private var transitionStarted = false
    @State private var ctaVisible = true
    @State private var floodAnimating = true

    private let screenHeight = UIScreen.main.bounds.height

    var body: some View {
        ZStack {
            Color(hex: "0b0c0e").ignoresSafeArea()

            switch activeScreen {
            case .goalSelection:
                GoalSelectionView(fadeContent: transitionStarted)
            case .aboutYou:
                AboutYouView(onBack: reverseTransition)
            }

            FloodView(offset: floodOffset, isAnimating: floodAnimating)

            if activeScreen == .goalSelection {
                VStack(spacing: 0) {
                    Spacer()
                    goalSelectionCTA
                }
                .ignoresSafeArea(edges: .bottom)
                .padding(.horizontal, 20)
                .opacity(ctaVisible ? 1 : 0)
                .animation(.easeInOut(duration: 0.35), value: ctaVisible)
            }
        }
        .ignoresSafeArea()
    }

    private var goalSelectionCTA: some View {
        VStack(spacing: 28) {
            VStack(spacing: 6) {
                Text("Earn 20% cashback")
                    .font(.custom("Geist-Regular", size: 13))
                    .foregroundStyle(Color(hex: "d4d7de"))
                    .lineSpacing(4)

                HStack(spacing: 2) {
                    Ph.coinVertical.regular
                        .color(.white)
                        .frame(width: 16, height: 16)

                    Text("Up to $100 on sign up")
                        .font(.custom("Geist-Medium", size: 15))
                        .foregroundStyle(.white)
                        .tracking(-0.15)
                }
            }

            Button(action: {
                ctaVisible = false
                triggerTransition()
            }) {
                Text("Continue")
                    .font(.custom("Geist-Medium", size: 16))
                    .foregroundStyle(Color(hex: "121417"))
                    .tracking(-0.16)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 13)
            }
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 40))
        }
        .padding(.bottom, 48)
    }

    private func reverseTransition() {
        // Flood descends back to parked position
        withAnimation(.timingCurve(0.55, 0, 0.15, 1, duration: 1.0)) {
            floodOffset = screenHeight * 0.6 + 180
        }

        // Swap to GoalSelectionView once flood covers screen, then immediately
        // trigger fade-in on the next frame so only the built-in 0.12s delay remains
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.60) {
            transitionStarted = true
            ctaVisible = false
            activeScreen = .goalSelection
            DispatchQueue.main.async {
                transitionStarted = false
            }
        }

        // Flood settles at parked position: CTA fades in, pulsating restarts
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            ctaVisible = true
            floodAnimating = true
        }
    }

    private func triggerTransition() {
        transitionStarted = true
        floodAnimating = false

        // Single continuous sweep: slow rise from bottom, fast through middle,
        // heavy deceleration at top so flood bottom blends with topGlow
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.13) {
            withAnimation(.timingCurve(0.55, 0, 0.15, 1, duration: 1.1)) {
                floodOffset = -(screenHeight * 0.46 + (screenHeight + 600) * 0.3)
            }
        }

        // Swap content while screen is fully covered (mid-animation)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.85) {
            activeScreen = .aboutYou
            transitionStarted = false
        }
    }
}

// MARK: - Flood View

private struct FloodView: View {
    let offset: CGFloat
    let isAnimating: Bool

    private let screenHeight = UIScreen.main.bounds.height

    var body: some View {
        Color.clear
            .ignoresSafeArea()
            .overlay(
                ZStack {
                    if isAnimating {
                        PulsingFloodEllipses(screenHeight: screenHeight)
                            .transition(.identity)
                    } else {
                        StaticFloodEllipses(screenHeight: screenHeight)
                            .transition(.identity)
                    }
                }
                .offset(y: offset)
            )
            .allowsHitTesting(false)
    }
}

private struct PulsingFloodEllipses: View {
    let screenHeight: CGFloat

    @State private var rotation: Double = 0
    @State private var pulse: CGFloat = 1.0
    @State private var opacity: Double = 0.2

    var body: some View {
        ZStack {
            Ellipse()
                .fill(Color(hex: "18496B"))
                .frame(width: (UIScreen.main.bounds.width + 40) * 1.2, height: (screenHeight + 600) * 0.6)
                .scaleEffect(pulse)
                .rotationEffect(.degrees(rotation))
                .blur(radius: 120)

            Ellipse()
                .stroke(Color(hex: "76B3F9"), lineWidth: 44)
                .frame(
                    width: (UIScreen.main.bounds.width + 40) * 1.08,
                    height: (screenHeight + 600) * 0.39
                )
                .scaleEffect(pulse * 0.96 + 0.04)
                .rotationEffect(.degrees(-rotation * 0.6))
                .opacity(opacity)
                .blur(radius: 104)
        }
        .onAppear {
            withAnimation(.linear(duration: 20).repeatForever(autoreverses: false)) {
                rotation = 360
            }
            withAnimation(.easeInOut(duration: 5).repeatForever(autoreverses: true)) {
                pulse = 1.12
            }
            withAnimation(.easeInOut(duration: 5).repeatForever(autoreverses: true)) {
                opacity = 1.0
            }
        }
    }
}

private struct StaticFloodEllipses: View {
    let screenHeight: CGFloat

    var body: some View {
        ZStack {
            Ellipse()
                .fill(Color(hex: "18496B"))
                .frame(width: (UIScreen.main.bounds.width + 40) * 1.2, height: (screenHeight + 600) * 0.6)
                .blur(radius: 120)

            Ellipse()
                .stroke(Color(hex: "76B3F9"), lineWidth: 44)
                .frame(
                    width: (UIScreen.main.bounds.width + 40) * 1.08,
                    height: (screenHeight + 600) * 0.39
                )
                .opacity(0.85)
                .blur(radius: 104)
        }
    }
}

#Preview {
    ContentView()
}
