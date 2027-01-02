import SwiftUI

struct FamilyTreeView: View {
    let rootMember: FamilyMember
    @State private var expandedMemberIDs: Set<UUID>

    init(rootMember: FamilyMember) {
        self.rootMember = rootMember
        _expandedMemberIDs = State(initialValue: [rootMember.id])
    }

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
    }
}

private struct RecursiveFamilyTreeView: View {
    let member: FamilyMember
    @Binding var expandedMemberIDs: Set<UUID>
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private var isExpanded: Bool {
        expandedMemberIDs.contains(member.id)
    }

    var body: some View {
        VStack(spacing: 0) {
            if member.children.isEmpty {
                FamilyNodeView(member: member)
                    .accessibilityIdentifier("family-node-\(member.name)")
            } else {
                Button {
                    toggleExpandedState()
                } label: {
                    VStack(spacing: 4) {
                        FamilyNodeView(member: member)
                        Label(isExpanded ? "Tap to collapse" : "Tap to expand", systemImage: isExpanded ? "chevron.up" : "chevron.down")
                            .font(.caption2)
                            .foregroundStyle(Color.accentBrown)
                    }
                }
                .buttonStyle(.plain)
                .accessibilityIdentifier("family-node-\(member.name)")
            }

            if isExpanded && !member.children.isEmpty {
                HStack(alignment: .top, spacing: 24) {
                    ForEach(member.children) { child in
                        RecursiveFamilyTreeView(
                            member: child,
                            expandedMemberIDs: $expandedMemberIDs
                        )
                        .anchorPreference(key: ChildBoundsKey.self, value: .bounds) { [child.id: $0] }
                    }
                }
                .padding(.top, 28)
                .overlayPreferenceValue(ChildBoundsKey.self) { bounds in
                    GeometryReader { geometry in
                        let centers = member.children.compactMap { child in
                            bounds[child.id].map { geometry[$0].midX }
                        }
                        ChildrenConnectorView(childCenters: centers)
                    }
                    .allowsHitTesting(false)
                    .accessibilityHidden(true)
                }
            }
        }
        .fixedSize(horizontal: true, vertical: false)
    }

    private func toggleExpandedState() {
        guard !member.children.isEmpty else { return }

        withAnimation(reduceMotion ? nil : .easeInOut(duration: 0.25)) {
            if isExpanded {
                expandedMemberIDs.remove(member.id)
            } else {
                expandedMemberIDs.insert(member.id)
            }
        }
    }
}

private struct ChildBoundsKey: PreferenceKey {
    static let defaultValue: [UUID: Anchor<CGRect>] = [:]

    static func reduce(value: inout [UUID: Anchor<CGRect>], nextValue: () -> [UUID: Anchor<CGRect>]) {
        value.merge(nextValue(), uniquingKeysWith: { _, latest in latest })
    }
}

private struct ChildrenConnectorView: View {
    let childCenters: [CGFloat]

    var body: some View {
        GeometryReader { proxy in
            Path { path in
                if let first = childCenters.min(), let last = childCenters.max() {
                    path.move(to: CGPoint(x: proxy.size.width / 2, y: 0))
                    path.addLine(to: CGPoint(x: proxy.size.width / 2, y: 14))
                    path.move(to: CGPoint(x: first, y: 14))
                    path.addLine(to: CGPoint(x: last, y: 14))
                    for x in childCenters {
                        path.move(to: CGPoint(x: x, y: 14))
                        path.addLine(to: CGPoint(x: x, y: 28))
                    }
                }
            }
            .stroke(Color.accentBrown.opacity(0.7), lineWidth: 1.4)
        }
    }
}

#Preview {
    NavigationStack {
        FamilyTreeView(rootMember: .sampleTree)
    }
}
