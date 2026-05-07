# PriorityMail 📧

![SwiftUI](https://img.shields.io/badge/SwiftUI-iOS_17.0%2B-orange)
![CoreML](https://img.shields.io/badge/CoreML-Offline-blue)
![Swift](https://img.shields.io/badge/Swift-5.9%2B-important)
![iOS](https://img.shields.io/badge/iOS-17.0%2B-gray)

**PriorityMail** is a cutting-edge iOS application that transforms your email experience by leveraging the power of on-device machine learning. Say goodbye to cluttered inboxes and endless scrolling—PriorityMail automatically categorizes your emails with remarkable accuracy, ensuring you see what matters most, right when it matters.

## ✨ Features

### 🧠 Intelligent Categorization
- **CoreML Powered**: Utilizes a sophisticated natural language processing model to analyze email content, sender, and context.
- **On-Device Processing**: All categorization happens locally on your device for maximum privacy and speed.
- **Auto-Categorization**: Automatically sorts incoming emails into intuitive categories as soon as they arrive.

### 📬 Smart Inbox Management
- **Haptic Feedback**: Subtle haptic feedback (`UIImpactFeedbackGenerator`) for a premium native iOS experience.
- **Quick Actions**: Effortlessly delete or mark emails as unread with intuitive swipe gestures (`.swipeActions`).
- **Real-Time Updates**: Pull-to-refresh background fetch ensures your inbox is always up-to-date.
- **Universal Search**: Instantly find emails using the native `.searchable` architecture.

### 🎨 Beautiful User Interface
- **Modern SwiftUI Design**: Clean, modern interface with glassmorphism and smooth `.spring` animations.
- **Symbol Effects**: Utilizes iOS 17's `.symbolEffect` framework for delightful, bouncing icons.
- **Categorical Filtering**: Easily filter your inbox by category using an animated pill menu.

## 🚀 Getting Started

### Prerequisites
- **Xcode 15.0** or later
- **iOS 17.0** or later
- **macOS 13.0** or later (for development)
- **Homebrew** & **xcodegen** (`brew install xcodegen`)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/bhushanasati25/PriorityMail-ML-Driven-Intelligent-Categorization-Engine-.git
   cd PriorityMail-ML-Driven-Intelligent-Categorization-Engine-
   ```

2. **Generate the Xcode Project**
   We use `xcodegen` to declaratively define the project structure and avoid merge conflicts.
   ```bash
   xcodegen generate
   ```

3. **Open in Xcode & Run**
   ```bash
   open PriorityMail.xcodeproj
   ```
   - Select an iOS 17.0+ simulator (e.g., iPhone 15 Pro)
   - Press `Cmd + R` to build and run!

## 📁 Project Structure

```text
PriorityMail/
├── Sources/                # Actual app target code
│   └── PriorityMail/
│       ├── Models/
│       ├── Views/
│       ├── ViewModels/
│       ├── Services/       # API Simulation layer
│       └── Resources/      # MailClassifier.mlmodel
├── Tests/                  # XCTest suite with XCTMetric performance telemetry
│   └── PriorityMailTests/
├── Scripts/                # Python and Swift scripts used to train the ML Model
│   ├── train_model.py
│   └── train_model.swift
├── project.yml             # xcodegen configuration file
├── .gitignore              # Swift and Xcode ignore rules
└── README.md
```

## 🧠 Machine Learning Model

The application uses a pre-trained CoreML model (`MailClassifier.mlmodel`) for email categorization. The model was trained using native Swift `CreateML` on a diverse dataset of emails and can accurately classify them into:
- Primary
- Promotions
- Updates
- Spam

### Model Training
To retrain or update the model, refer to the `Scripts/` directory. You can run the provided `train_model.swift` script to effortlessly regenerate the text classification `.mlmodel`.

## 🔐 Privacy Features

- **100% On-Device Processing**: No email content is ever sent to a server for inference.
- **Offline Capable**: Works seamlessly without an internet connection.
- **Data Protection**: Built with Apple's privacy-preserving technologies.

## 📱 Supported Platforms

- ✅ **iOS 17.0+**
- ✅ **iPadOS 17.0+**
- ✅ **macOS 14.0+** (Designed for iPad destination)

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 📞 Contact

**Bhushan Asati**

Project Link: [https://github.com/bhushanasati25/PriorityMail-ML-Driven-Intelligent-Categorization-Engine-](https://github.com/bhushanasati25/PriorityMail-ML-Driven-Intelligent-Categorization-Engine-)