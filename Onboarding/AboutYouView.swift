import SwiftUI

struct AboutYouView: View {

    var onBack: () -> Void = {}

    @State private var contentVisible = false
    @State private var contentDismissing = false
    @State private var glowNudge: CGFloat = 0

    var body: some View {
        ZStack(alignment: .bottom) {
            Color(hex: "0b0c0e").ignoresSafeArea()

            topGlow.opacity(0)

            VStack(spacing: 0) {
                navigationBar

                Text("Tell us about you?")
                    .font(.custom("LibreBaskerville-Regular", size: 24))
                    .foregroundStyle(.white)
                    .tracking(-0.48)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, 20)
                    .opacity(contentVisible && !contentDismissing ? 1 : 0)
                    .animation(.easeInOut(duration: 0.35), value: contentDismissing)
                    .animation(.easeInOut(duration: 0.45), value: contentVisible)

                Spacer()

                bottomCTA
                    .opacity(contentVisible && !contentDismissing ? 1 : 0)
                    .animation(.easeInOut(duration: 0.35), value: contentDismissing)
                    .animation(.easeInOut(duration: 0.4).delay(0.25), value: contentVisible)
            }
            .ignoresSafeArea(edges: .top)
            .ignoresSafeArea(edges: .bottom)
            .padding(.top, 76)
            .padding(.horizontal, 20)
            .onAppear {
                // Subtle upward nudge just before flood exits screen top
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                    withAnimation(.easeOut(duration: 0.5)) {
                        glowNudge = -18
                    }
                }
                // Content fades in after flood clears
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    contentVisible = true
                }
            }
        }
    }

    // MARK: Top Glow

    private var topGlow: some View {
        Ellipse()
            .fill(Color(hex: "18496B"))
            .frame(width: UIScreen.main.bounds.width, height: 190)
            .blur(radius: 88)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .offset(y: -120 + glowNudge)
            .ignoresSafeArea(edges: .top)
            .allowsHitTesting(false)
    }

    // MARK: Navigation Bar

    private var navigationBar: some View {
        HStack {
            Button(action: {
                contentDismissing = true
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.30) {
                    onBack()
                }
            }) {
                Image(systemName: "arrow.left")
                    .foregroundStyle(.white)
                    .frame(width: 44, height: 44)
            }
            .glassEffect(in: Circle())
            Spacer()
        }
        .padding(.bottom, 20)
    }

    // MARK: Bottom CTA

    private var bottomCTA: some View {
        VStack {
            Button(action: {}) {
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
}

#Preview {
    AboutYouView()
}
