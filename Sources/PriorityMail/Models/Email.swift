import Foundation

/// Represents an email in the user's inbox.
struct Email: Identifiable, Equatable {
    let id = UUID()
    let sender: String
    let subject: String
    let snippet: String
    let date: Date
    var category: EmailCategory?
    
    var contentForClassification: String {
        return "\(subject) \(snippet)"
    }
}

/// The intelligent categories determined by our ML model.
enum EmailCategory: String, CaseIterable, Equatable {
    case primary = "Primary"
    case promotions = "Promotions"
    case updates = "Updates"
    case spam = "Spam"
    
    // Fallback if the model returns something unexpected
    case unknown = "Unknown"
}
