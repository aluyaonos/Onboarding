import SwiftUI
import PhosphorSwift

// MARK: - Goal Selection View

struct GoalSelectionView: View {

    var fadeContent: Bool = false

    @State private var selectedGoal: GoalOption? = nil

    private var isSmallScreen: Bool {
        UIScreen.main.bounds.height < 700
    }

    enum GoalOption {
        case growMoney, manageSpending
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            Color(hex: "0b0c0e").ignoresSafeArea()

            VStack(spacing: 0) {
                navigationBar
                header
                goalCards
                Spacer()
            }
            .ignoresSafeArea(edges: .top)
            .ignoresSafeArea(edges: .bottom)
            .padding(.top, 76)
            .padding(.horizontal, 20)
            .opacity(fadeContent ? 0 : 1)
            .animation(.easeInOut(duration: 0.4).delay(0.12), value: fadeContent)
        }
    }

    // MARK: Navigation Bar

    private var navigationBar: some View {
        HStack {
            Button(action: {}) {
                Image(systemName: "arrow.left")
                    .foregroundStyle(.white)
                    .frame(width: 44, height: 44)
            }
            .glassEffect(in: Circle())
            Spacer()
            Button(action: {}) {
                Text("Skip")
                    .font(.custom("Geist-Medium", size: 13))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 16)
                    .frame(height: 44)
            }
            .glassEffect(in: Capsule())
        }
        .padding(.bottom, 20)
    }

    // MARK: Header

    private var header: some View {
        VStack(spacing: 8) {
            Image("Icons/Logo")
                .resizable()
                .scaledToFit()
                .frame(width: 48, height: 48)

            Text("Pick a goal to get started with Bleo")
                .font(.custom("LibreBaskerville-Regular", size: 24))
                .foregroundStyle(.white)
                .multilineTextAlignment(.center)
                .tracking(-0.48)
                .frame(width: 237)
        }
        .padding(.top, 12)
        .padding(.bottom, isSmallScreen ? 20 : 36)
    }

    // MARK: Goal Cards

    private var goalCards: some View {
        VStack(spacing: 6) {
            GoalCard(
                title: "Grow my money",
                description: "Get personalised investment plans and track returns.",
                isSelected: selectedGoal == .growMoney
            ) {
                withAnimation(.easeInOut(duration: 0.15)) {
                    selectedGoal = .growMoney
                }
            }

            GoalCard(
                title: "Manage daily spending",
                description: "Stay on top of budgets, and control of your daily finances.",
                isSelected: selectedGoal == .manageSpending
            ) {
                withAnimation(.easeInOut(duration: 0.15)) {
                    selectedGoal = .manageSpending
                }
            }

            Text("Choosing a goal helps Bleo personalise\nwhat you see first.")
                .font(.custom("Geist-Regular", size: 13))
                .foregroundStyle(Color(hex: "929aab"))
                .multilineTextAlignment(.center)
                .lineSpacing(4)
                .padding(.horizontal, 20)
                .padding(.vertical, 8)
        }
        .padding(8)
        .background(Color(hex: "121417"))
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }

}

// MARK: - Goal Card Component

private struct GoalCard: View {
    let title: String
    let description: String
    let isSelected: Bool
    let onTap: () -> Void

    @State private var revealProgress: CGFloat = 0

    var body: some View {
        HStack(spacing: 40) {
            HStack(spacing: 12) {
                Image("Icons/Logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 40, height: 40)

                VStack(alignment: .leading, spacing: 6) {
                    Text(title)
                        .font(.custom("Geist-Medium", size: 15))
                        .foregroundStyle(.white)
                        .tracking(-0.15)

                    Text(description)
                        .font(.custom("Geist-Regular", size: 13))
                        .foregroundStyle(Color(hex: "d4d7de"))
                        .lineSpacing(4)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }

            radioButton
        }
        .padding(16)
        .background(Color(hex: "1f2228"))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .overlay(
            ZStack {
                // All sides at reduced opacity — sets the left side glow level
                RoundedRectangle(cornerRadius: 12)
                    .inset(by: 1)
                    .stroke(Color(hex: "4EB2F5").opacity(0.15), lineWidth: 1.75)
                    .blur(radius: 10)

                // Right, top, bottom restored to full opacity
                RoundedRectangle(cornerRadius: 12)
                    .inset(by: 1)
                    .stroke(Color(hex: "4EB2F5").opacity(0.35), lineWidth: 1.45)
                    .blur(radius: 10)
                    .mask(
                        LinearGradient(
                            stops: [
                                .init(color: .clear, location: 0.0),
                                .init(color: .white, location: 0.35)
                            ],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
            }
            .mask(
                GeometryReader { geo in
                    HStack(spacing: 0) {
                        Spacer(minLength: 0)
                        Color.white
                            .frame(width: revealProgress * geo.size.width)
                    }
                }
            )
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .allowsHitTesting(false)
        )
        .onTapGesture { onTap() }
        .onAppear {
            revealProgress = isSelected ? 1 : 0
        }
        .onChange(of: isSelected) { _, selected in
            withAnimation(.spring(response: 0.55, dampingFraction: 0.82, blendDuration: 0)) {
                revealProgress = selected ? 1 : 0
            }
        }
    }

    private var radioButton: some View {
        ZStack {
            if isSelected {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color(hex: "0099ff"))
                    .frame(width: 20, height: 20)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color(hex: "113248"), lineWidth: 1)
                    )
                Ph.check.bold
                    .color(.white)
                    .frame(width: 12, height: 12)
                    .transition(.scale(scale: 0.5).combined(with: .opacity))
            } else {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color(hex: "121417"))
                    .frame(width: 20, height: 20)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color(hex: "282c34"), lineWidth: 1)
                    )
            }
        }
        .animation(.spring(response: 0.4, dampingFraction: 0.75, blendDuration: 0), value: isSelected)
    }
}

// MARK: - Color Hex Extension

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 255, 255, 255)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

// MARK: - Preview

#Preview {
    GoalSelectionView()
}
