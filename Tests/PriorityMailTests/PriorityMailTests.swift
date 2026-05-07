import XCTest
@testable import PriorityMail

final class PriorityMailTests: XCTestCase {
    
    var viewModel: InboxViewModel!

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
        viewModel = InboxViewModel()
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
        viewModel = nil
    }

    func testInitialState() throws {
        XCTAssertEqual(viewModel.emails.count, 7)
        XCTAssertFalse(viewModel.isCategorizing)
        XCTAssertEqual(viewModel.progress, 0.0)
    }

    func testEmailCategorization() async throws {
        // Test that emails start uncategorized
        for email in viewModel.emails {
            XCTAssertNil(email.category)
        }
        
        // Trigger categorization
        await viewModel.categorizeEmails()
        
        // Check if all emails have been categorized
        for email in viewModel.emails {
            XCTAssertNotNil(email.category)
            XCTAssertNotEqual(email.category, .unknown, "Model should return a valid category")
        }
    }
    
    // Performance Telemetry Test using XCTMetric
    func testCategorizationPerformance() throws {
        let metrics: [XCTMetric] = [XCTClockMetric(), XCTMemoryMetric()]
        
        let measureOptions = XCTMeasureOptions()
        measureOptions.iterationCount = 5
        
        measure(metrics: metrics, options: measureOptions) {
            let exp = expectation(description: "Categorization completed")
            
            Task {
                await viewModel.categorizeEmails()
                exp.fulfill()
            }
            
            wait(for: [exp], timeout: 10.0)
        }
    }
}
