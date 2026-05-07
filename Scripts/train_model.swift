import Foundation
import CreateML

let trainingData = [
    // Primary
    "Hey, let's catch up over coffee tomorrow.", "Primary",
    "Your project proposal has been approved.", "Primary",
    "Are we still on for the meeting at 3 PM?", "Primary",
    "Mom: Call me when you get home.", "Primary",
    "Can you review the attached document?", "Primary",
    
    // Promotions
    "Save 50% on all electronics this weekend!", "Promotions",
    "Limited time offer: Get your free trial now.", "Promotions",
    "You won't believe these Black Friday deals.", "Promotions",
    "Exclusive discount just for you inside.", "Promotions",
    "Clearance sale starts today!", "Promotions",
    
    // Updates
    "Your package has been shipped and is on the way.", "Updates",
    "Your receipt from Apple.", "Updates",
    "Payment confirmation for your recent order.", "Updates",
    "Security alert: New login from Mac.", "Updates",
    "Your password was successfully changed.", "Updates",
    
    // Spam
    "CONGRATULATIONS! You've won a $1000 gift card!", "Spam",
    "Earn money fast from home! No experience needed.", "Spam",
    "Hot stock tip for guaranteed returns.", "Spam",
    "You have a pending delivery, click here to claim.", "Spam",
    "Enlarge your bank account easily.", "Spam"
]

var textData = [String]()
var labelData = [String]()

for i in stride(from: 0, to: trainingData.count, by: 2) {
    textData.append(trainingData[i])
    labelData.append(trainingData[i+1])
}

let dataTable = try MLDataTable(dictionary: [
    "text": textData,
    "label": labelData
])

let model = try MLTextClassifier(trainingData: dataTable, textColumn: "text", labelColumn: "label")

let metaData = MLModelMetadata(author: "Antigravity", shortDescription: "Email Text Classifier", version: "1.0")

try model.write(to: URL(fileURLWithPath: "MailClassifier.mlmodel"), metadata: metaData)
print("Successfully saved MailClassifier.mlmodel!")
