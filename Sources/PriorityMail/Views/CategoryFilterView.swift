import SwiftUI

struct CategoryFilterView: View {
    @Binding var selectedCategory: EmailCategory?
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                FilterPill(title: "All", isSelected: selectedCategory == nil) {
                    withAnimation { selectedCategory = nil }
                }
                
                ForEach(EmailCategory.allCases.filter { $0 != .unknown }, id: \.self) { category in
                    FilterPill(
                        title: category.rawValue,
                        color: colorForCategory(category),
                        isSelected: selectedCategory == category
                    ) {
                        withAnimation { selectedCategory = category }
                    }
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 8)
        }
    }
    
    private func colorForCategory(_ category: EmailCategory) -> Color {
        switch category {
        case .primary: return .blue
        case .promotions: return .green
        case .updates: return .orange
        case .spam: return .red
        case .unknown: return .gray
        }
    }
}

struct FilterPill: View {
    let title: String
    var color: Color = .blue
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline)
                .fontWeight(isSelected ? .bold : .medium)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .foregroundColor(isSelected ? .white : .primary)
                .background(
                    Capsule()
                        .fill(isSelected ? color : Color(uiColor: .tertiarySystemGroupedBackground))
                )
                .overlay(
                    Capsule()
                        .strokeBorder(isSelected ? color : Color.gray.opacity(0.3), lineWidth: 1)
                )
        }
        .accessibilityLabel("Filter by \(title)")
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}
