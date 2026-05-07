import Foundation
import CoreML

/// A service to wrap the CoreML model for easy asynchronous access.
actor MailClassifierService {
    
    static let shared = MailClassifierService()
    
    private var model: MailClassifier?
    
    private init() {
        // Load the model in the background if possible, or initialize it lazily
        do {
            let config = MLModelConfiguration()
            // Using CPU only for deterministic behavior in simulator, or let CoreML decide.
            config.computeUnits = .all
            self.model = try MailClassifier(configuration: config)
        } catch {
            print("Failed to load MailClassifier model: \(error)")
        }
    }
    
    /// Predicts the category of a given text using the offline CoreML model.
    /// This runs asynchronously to prevent blocking the main thread.
    func predictCategory(for text: String) async -> EmailCategory {
        guard let model = model else { return .unknown }
        
        do {
            // The generated CoreML Swift class has a `prediction(text:)` method
            let prediction = try model.prediction(text: text)
            let label = prediction.label
            
            return EmailCategory(rawValue: label) ?? .unknown
        } catch {
            print("Prediction error: \(error)")
            return .unknown
        }
    }
}
