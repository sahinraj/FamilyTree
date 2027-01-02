import SwiftUI

struct HomeScreenView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [.gradientTop, .gradientBottom],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                VStack(spacing: 24) {
                    Image(systemName: "person.3.sequence.fill")
                        .font(.system(size: 58))
                        .foregroundStyle(.white)

                    Text("Welcome to FamilyRoots")
                        .font(.title2.bold())
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.white)

                    VStack(spacing: 14) {
                        NavigationLink("Sign Up") {
                            FamilyTreeView(rootMember: .sampleTree)
                        }
                        .buttonStyle(PrimaryButtonStyle())

                        NavigationLink("Log In") {
                            FamilyTreeView(rootMember: .sampleTree)
                        }
                        .buttonStyle(SecondaryButtonStyle())
                    }
                }
                .padding(24)
            }
        }
    }
}

private struct PrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .foregroundStyle(.white)
            .padding(.vertical, 14)
            .frame(maxWidth: .infinity)
            .background(Color.primaryGreen)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .opacity(configuration.isPressed ? 0.85 : 1.0)
    }
}

private struct SecondaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .foregroundStyle(Color.accentBrown)
            .padding(.vertical, 14)
            .frame(maxWidth: .infinity)
            .background(.white.opacity(0.9))
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .opacity(configuration.isPressed ? 0.85 : 1.0)
    }
}

#Preview {
    HomeScreenView()
}
