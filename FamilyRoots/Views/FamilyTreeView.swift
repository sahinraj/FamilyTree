import SwiftUI

struct FamilyTreeView: View {
    let rootMember: FamilyMember
    @State private var expandedMemberIDs: Set<UUID> = []

    var body: some View {
        ScrollView([.horizontal, .vertical]) {
            RecursiveFamilyTreeView(
                member: rootMember,
                expandedMemberIDs: $expandedMemberIDs
            )
            .padding(24)
        }
        .navigationTitle("Family Tree")
        .navigationBarTitleDisplayMode(.inline)
        .background(Color(.systemGroupedBackground))
        .onAppear {
            expandedMemberIDs.insert(rootMember.id)
        }
    }
}

private struct RecursiveFamilyTreeView: View {
    let member: FamilyMember
    @Binding var expandedMemberIDs: Set<UUID>

    private var isExpanded: Bool {
        expandedMemberIDs.contains(member.id)
    }

    var body: some View {
        VStack(spacing: 10) {
            Button {
                toggleExpandedState()
            } label: {
                VStack(spacing: 4) {
                    FamilyNodeView(member: member)

                    if !member.children.isEmpty {
                        Label(isExpanded ? "Tap to collapse" : "Tap to expand", systemImage: isExpanded ? "chevron.up" : "chevron.down")
                            .font(.caption2)
                            .foregroundStyle(Color.accentBrown)
                    }
                }
            }
            .buttonStyle(.plain)

            if isExpanded && !member.children.isEmpty {
                ChildrenConnectorView(childrenCount: member.children.count)
                    .frame(height: 24)
                    .padding(.horizontal, 6)

                HStack(alignment: .top, spacing: 24) {
                    ForEach(member.children) { child in
                        RecursiveFamilyTreeView(
                            member: child,
                            expandedMemberIDs: $expandedMemberIDs
                        )
                    }
                }
            }
        }
        .animation(.easeInOut(duration: 0.25), value: isExpanded)
    }

    private func toggleExpandedState() {
        guard !member.children.isEmpty else { return }

        if isExpanded {
            expandedMemberIDs.remove(member.id)
        } else {
            expandedMemberIDs.insert(member.id)
        }
    }
}

private struct ChildrenConnectorView: View {
    let childrenCount: Int

    var body: some View {
        GeometryReader { proxy in
            let width = proxy.size.width
            let height = proxy.size.height
            let centerX = width / 2
            let childY = height

            ZStack {
                if childrenCount > 1 {
                    ConnectionLineView(
                        from: CGPoint(x: 8, y: childY),
                        to: CGPoint(x: width - 8, y: childY)
                    )
                    .stroke(Color.accentBrown.opacity(0.7), lineWidth: 1.4)
                }

                ConnectionLineView(
                    from: CGPoint(x: centerX, y: 0),
                    to: CGPoint(x: centerX, y: childY)
                )
                .stroke(Color.accentBrown.opacity(0.7), lineWidth: 1.4)
            }
        }
    }
}

#Preview {
    NavigationStack {
        FamilyTreeView(rootMember: .sampleTree)
    }
}
