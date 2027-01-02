import SwiftUI

struct FamilyNodeView: View {
    let member: FamilyMember

    var body: some View {
        VStack(spacing: 8) {
            Circle()
                .fill(Color.primaryGreen)
                .frame(width: 60, height: 60)
                .overlay(
                    Text(member.initials)
                        .foregroundStyle(.white)
                        .bold()
                        .lineLimit(1)
                        .minimumScaleFactor(0.5)
                        .accessibilityHidden(true)
                )

            Text(member.name)
                .font(.subheadline)
                .bold()
                .foregroundStyle(.primary)

            Text(member.relationship)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(12)
        .accessibilityElement(children: .combine)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.primaryGreen.opacity(0.25), lineWidth: 1)
        )
    }
}

#Preview {
    FamilyNodeView(member: .sampleTree)
}
