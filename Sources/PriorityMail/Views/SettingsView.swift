import SwiftUI

struct SettingsView: View {
    @AppStorage("autoCategorize") private var autoCategorize = true
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Machine Learning")) {
                    Toggle("Auto-categorize new emails", isOn: $autoCategorize)
                        .tint(.blue)
                    
                    HStack {
                        Text("Model Version")
                        Spacer()
                        Text("1.0 (CoreML)")
                            .foregroundColor(.secondary)
                    }
                    
                    HStack {
                        Text("Inference Location")
                        Spacer()
                        Text("On-Device (Offline)")
                            .foregroundColor(.secondary)
                    }
                }
                
                Section(header: Text("About PriorityMail")) {
                    Text("This application demonstrates a professional, fully-offline CoreML integration for intelligent text classification.")
                        .font(.footnote)
                        .foregroundColor(.secondary)
                }
            }
            .navigationTitle("Settings")
        }
    }
}
