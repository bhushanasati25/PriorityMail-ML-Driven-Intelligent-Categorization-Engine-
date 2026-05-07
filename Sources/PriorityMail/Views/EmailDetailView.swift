import SwiftUI

struct EmailDetailView: View {
    let email: Email
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Header
                VStack(alignment: .leading, spacing: 8) {
                    Text(email.subject)
                        .font(.title)
                        .fontWeight(.bold)
                    
                    HStack {
                        ZStack {
                            Circle()
                                .fill(Color.gray.opacity(0.2))
                                .frame(width: 40, height: 40)
                            
                            Text(String(email.sender.prefix(1)).uppercased())
                                .font(.headline)
                                .foregroundColor(.primary)
                        }
                        
                        VStack(alignment: .leading) {
                            Text(email.sender)
                                .font(.headline)
                            Text(email.date, style: .date)
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                    }
                }
                .padding(.bottom, 10)
                
                Divider()
                
                // ML Category Badge
                if let category = email.category {
                    HStack {
                        Image(systemName: "sparkles")
                        Text("Intelligently categorized as ") +
                        Text(category.rawValue.uppercased()).fontWeight(.bold)
                    }
                    .font(.caption)
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.blue.opacity(0.1))
                    .foregroundColor(.blue)
                    .cornerRadius(12)
                }
                
                // Body
                Text(email.snippet)
                    .font(.body)
                    .lineSpacing(6)
                    .padding(.top, 10)
                
                Spacer()
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}
