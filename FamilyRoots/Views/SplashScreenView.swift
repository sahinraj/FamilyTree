import SwiftUI

struct SplashScreenView: View {
    @State private var isActive = false
    @State private var isAnimating = false

    var body: some View {
        Group {
            if isActive {
                HomeScreenView()
            } else {
                ZStack {
                    LinearGradient(
                        colors: [.gradientTop, .gradientBottom],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                    .ignoresSafeArea()

                    VStack(spacing: 20) {
                        Image(systemName: "tree.fill")
                            .font(.system(size: 72))
                            .foregroundStyle(.white)

                        Text("FamilyRoots")
                            .font(.largeTitle.bold())
                            .foregroundStyle(.white)
                    }
                    .scaleEffect(isAnimating ? 1 : 0.85)
                    .opacity(isAnimating ? 1 : 0.4)
                    .animation(.easeOut(duration: 0.7), value: isAnimating)
                }
                .onAppear {
                    isAnimating = true

                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.6) {
                        withAnimation {
                            isActive = true
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    SplashScreenView()
}
