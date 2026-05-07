import Foundation

/// A mock API service to simulate pulling fresh emails from a remote server.
class EmailAPIService {
    
    static let shared = EmailAPIService()
    
    private init() {}
    
    /// Fetches a batch of raw, uncategorized emails from the "server".
    func fetchNewEmails() async throws -> [Email] {
        // Simulate network latency (0.5 to 1.5 seconds)
        let delay = UInt64.random(in: 500_000_000...1_500_000_000)
        try await Task.sleep(nanoseconds: delay)
        
        // Random assortment of fresh emails
        return [
            Email(sender: "GitHub", subject: "Review requested on PR #142", snippet: "You have been requested to review the new ML architecture pull request.", date: Date()),
            Email(sender: "Netflix", subject: "New movies added this week", snippet: "Check out the latest action thrillers available now.", date: Date().addingTimeInterval(-1200)),
            Email(sender: "Security Alert", subject: "Suspicious sign-in attempt prevented", snippet: "We blocked a sign-in attempt from an unrecognized device in Russia.", date: Date().addingTimeInterval(-3600)),
            Email(sender: "Uber Eats", subject: "Hungry? Here's $15 off", snippet: "Use code EATS15 at checkout for your next order.", date: Date().addingTimeInterval(-7200)),
            Email(sender: "Dr. Roberts", subject: "Upcoming Appointment Reminder", snippet: "Just reminding you about your dental checkup tomorrow at 9 AM.", date: Date().addingTimeInterval(-86400)),
            Email(sender: "Unknown Sender", subject: "You have 1 pending crypto transfer!", snippet: "Claim your 1.5 BTC before the link expires today.", date: Date().addingTimeInterval(-90000))
        ]
    }
}
