import SwiftUI

struct EmailRowView: View {
    let email: Email
    @Environment(\.dynamicTypeSize) var dynamicTypeSize
    
    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            // Profile Initial Circle
            ZStack {
                Circle()
                    .fill(colorForCategory(email.category).opacity(0.2))
                    .frame(width: 50, height: 50)
                
                Text(String(email.sender.prefix(1)).uppercased())
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(colorForCategory(email.category))
            }
            .accessibilityHidden(true) // Hidden from VoiceOver as it's decorative
            
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(email.sender)
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)
                        .lineLimit(1)
                    
                    Spacer()
                    
                    Text(email.date, style: .time)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                Text(email.subject)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(.primary)
                    .lineLimit(2)
                
                Text(email.snippet)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
                    .truncationMode(.tail)
                
                if let category = email.category {
                    HStack {
                        Image(systemName: iconForCategory(category))
                            .font(.caption2)
                        Text(category.rawValue.uppercased())
                            .font(.caption2)
                            .fontWeight(.bold)
                            .tracking(1.2)
                    }
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(colorForCategory(category).opacity(0.15))
                    .foregroundColor(colorForCategory(category))
                    .clipShape(Capsule())
                    .padding(.top, 4)
                }
            }
        }
        .padding(.vertical, 8)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(email.sender), \(email.subject)")
        .accessibilityHint(email.category != nil ? "Categorized as \(email.category!.rawValue)" : "Uncategorized")
    }
    
    // UI Helpers
    private func colorForCategory(_ category: EmailCategory?) -> Color {
        guard let category = category else { return .gray }
        switch category {
        case .primary: return .blue
        case .promotions: return .green
        case .updates: return .orange
        case .spam: return .red
        case .unknown: return .gray
        }
    }
    
    private func iconForCategory(_ category: EmailCategory?) -> String {
        guard let category = category else { return "questionmark.circle.fill" }
        switch category {
        case .primary: return "person.crop.circle.fill"
        case .promotions: return "tag.fill"
        case .updates: return "bell.fill"
        case .spam: return "xmark.shield.fill"
        case .unknown: return "questionmark.circle.fill"
        }
    }
}
