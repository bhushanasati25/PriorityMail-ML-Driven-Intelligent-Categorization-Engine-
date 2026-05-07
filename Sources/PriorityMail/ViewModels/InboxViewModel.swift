import Foundation
import SwiftUI
import Observation

@Observable
class InboxViewModel {
    var emails: [Email] = []
    var isCategorizing: Bool = false
    var isFetching: Bool = false
    var progress: Double = 0.0
    
    // Filtering and Searching state
    var selectedCategory: EmailCategory? = nil
    var searchText: String = ""
    
    var filteredEmails: [Email] {
        var result = emails
        
        // 1. Filter by category
        if let category = selectedCategory {
            result = result.filter { $0.category == category }
        }
        
        // 2. Filter by search text
        if !searchText.isEmpty {
            result = result.filter { email in
                email.subject.localizedCaseInsensitiveContains(searchText) ||
                email.sender.localizedCaseInsensitiveContains(searchText) ||
                email.snippet.localizedCaseInsensitiveContains(searchText)
            }
        }
        
        return result.sorted { $0.date > $1.date }
    }
    
    init() {
        // Initial mock data
        self.emails = [
            Email(sender: "Alice Smith", subject: "Hey, let's catch up over coffee tomorrow.", snippet: "It's been a while since we talked.", date: Date().addingTimeInterval(-3600)),
            Email(sender: "BestBuy", subject: "Save 50% on all electronics this weekend!", snippet: "Don't miss out on these deals.", date: Date().addingTimeInterval(-7200))
        ]
    }
    
    func deleteEmail(id: UUID) {
        emails.removeAll { $0.id == id }
    }
    
    /// Pull down new emails from the mock API
    func fetchEmails() async {
        guard !isFetching else { return }
        isFetching = true
        
        do {
            let newEmails = try await EmailAPIService.shared.fetchNewEmails()
            
            // Append new emails avoiding duplicates
            for email in newEmails {
                if !self.emails.contains(where: { $0.subject == email.subject }) {
                    self.emails.append(email)
                }
            }
            
            // Auto-categorize if enabled in Settings
            let autoCategorize = UserDefaults.standard.bool(forKey: "autoCategorize")
            // Default to true if not set yet
            if UserDefaults.standard.object(forKey: "autoCategorize") == nil || autoCategorize {
                await categorizeEmails()
            } else {
                // Haptic feedback for new mail
                let impact = UIImpactFeedbackGenerator(style: .light)
                impact.impactOccurred()
            }
            
        } catch {
            print("Failed to fetch emails: \(error)")
        }
        
        isFetching = false
    }
    
    /// Categorizes all uncategorized emails asynchronously
    func categorizeEmails() async {
        guard !isCategorizing else { return }
        isCategorizing = true
        progress = 0.0
        
        let uncategorizedIndices = emails.indices.filter { emails[$0].category == nil }
        let total = uncategorizedIndices.count
        
        guard total > 0 else {
            isCategorizing = false
            return
        }
        
        var current = 0
        
        for index in uncategorizedIndices {
            let email = emails[index]
            
            let category = await MailClassifierService.shared.predictCategory(for: email.contentForClassification)
            emails[index].category = category
            
            current += 1
            progress = Double(current) / Double(total)
            
            // Haptic feedback per categorization
            let impact = UIImpactFeedbackGenerator(style: .rigid)
            impact.impactOccurred()
            
            try? await Task.sleep(nanoseconds: 100_000_000)
        }
        
        // Final success haptic
        let notification = UINotificationFeedbackGenerator()
        notification.notificationOccurred(.success)
        
        isCategorizing = false
    }
}
