import SwiftUI

struct ContentView: View {
    @State private var viewModel = InboxViewModel()
    @State private var animateSparkles = false
    
    var body: some View {
        TabView {
            // INBOX TAB
            NavigationStack {
                VStack(spacing: 0) {
                    CategoryFilterView(selectedCategory: $viewModel.selectedCategory)
                        .background(Color(uiColor: .systemGroupedBackground))
                    
                    ZStack(alignment: .bottom) {
                        List {
                            ForEach(viewModel.filteredEmails) { email in
                                ZStack {
                                    NavigationLink(destination: EmailDetailView(email: email)) {
                                        EmptyView()
                                    }
                                    .opacity(0)
                                    
                                    EmailRowView(email: email)
                                }
                                .listRowSeparator(.hidden)
                                .listRowBackground(
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(Color(uiColor: .secondarySystemGroupedBackground))
                                        .padding(.vertical, 4)
                                        .padding(.horizontal, 8)
                                )
                                .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                                    Button(role: .destructive) {
                                        withAnimation {
                                            viewModel.deleteEmail(id: email.id)
                                        }
                                    } label: {
                                        Label("Delete", systemImage: "trash")
                                    }
                                }
                                .swipeActions(edge: .leading) {
                                    Button {
                                        // Mock action: Mark as unread
                                        let impact = UIImpactFeedbackGenerator(style: .light)
                                        impact.impactOccurred()
                                    } label: {
                                        Label("Unread", systemImage: "envelope.badge")
                                    }
                                    .tint(.blue)
                                }
                            }
                        }
                        .listStyle(.plain)
                        .background(Color(uiColor: .systemGroupedBackground))
                        .refreshable {
                            await viewModel.fetchEmails()
                        }
                        .searchable(text: $viewModel.searchText, prompt: "Search emails, subjects, senders...")
                        .overlay {
                            if viewModel.filteredEmails.isEmpty {
                                ContentUnavailableView(
                                    "No Emails Found",
                                    systemImage: "magnifyingglass",
                                    description: Text("Try adjusting your search or category filter.")
                                )
                            }
                        }
                        
                        // Categorization Progress Overlay
                        if viewModel.isCategorizing {
                            VStack(spacing: 12) {
                                ProgressView(value: viewModel.progress)
                                    .progressViewStyle(.linear)
                                    .tint(.blue)
                                
                                Text("Intelligently categorizing your inbox...")
                                    .font(.caption)
                                    .fontWeight(.medium)
                                    .foregroundColor(.secondary)
                            }
                            .padding()
                            .background(.regularMaterial)
                            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                            .shadow(color: .black.opacity(0.1), radius: 10, y: 5)
                            .padding()
                            .transition(.move(edge: .bottom).combined(with: .opacity))
                        }
                    }
                }
                .navigationTitle("PriorityMail")
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button(action: {
                            Task {
                                animateSparkles.toggle()
                                withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
                                    await viewModel.categorizeEmails()
                                }
                            }
                        }) {
                            Image(systemName: "sparkles")
                                .symbolEffect(.bounce, value: animateSparkles)
                                .foregroundColor(.blue)
                                .font(.headline)
                        }
                        .disabled(viewModel.isCategorizing)
                        .accessibilityLabel("Categorize Inbox")
                        .accessibilityHint("Runs the CoreML model to intelligently categorize all emails.")
                    }
                }
                .task {
                    if viewModel.emails.count <= 2 {
                        await viewModel.fetchEmails()
                    }
                }
            }
            .tabItem {
                Label("Inbox", systemImage: "tray.fill")
            }
            
            // SETTINGS TAB
            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
        }
    }
}
