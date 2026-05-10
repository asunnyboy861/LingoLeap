import SwiftUI

struct SettingsView: View {
    @State private var viewModel = SettingsViewModel()
    @State private var storeManager = StoreManager()
    @State private var showPaywall = false

    private let supportURL = "https://asunnyboy861.github.io/LingoLeap/support.html"
    private let privacyURL = "https://asunnyboy861.github.io/LingoLeap/privacy.html"
    private let termsURL = "https://asunnyboy861.github.io/LingoLeap/terms.html"

    var body: some View {
        Form {
            Section("Study") {
                Stepper("Daily new cards: \(viewModel.dailyNewCardsLimit)", value: $viewModel.dailyNewCardsLimit, in: 5...50, step: 5)
                    .onChange(of: viewModel.dailyNewCardsLimit) { _, _ in viewModel.saveDailyLimit() }
            }

            Section("Reminders") {
                Toggle("Daily Reminder", isOn: $viewModel.reminderEnabled)
                    .onChange(of: viewModel.reminderEnabled) { _, _ in viewModel.toggleReminder() }

                if viewModel.reminderEnabled {
                    DatePicker("Reminder Time", selection: viewModel.reminderDate, displayedComponents: .hourAndMinute)
                        .onChange(of: viewModel.reminderHour) { _, _ in viewModel.saveReminderTime() }
                        .onChange(of: viewModel.reminderMinute) { _, _ in viewModel.saveReminderTime() }
                }
            }

            Section("Pro") {
                HStack {
                    Text("Status")
                    Spacer()
                    Text(storeManager.isPro ? "Pro" : "Free")
                        .foregroundStyle(storeManager.isPro ? .green : .secondary)
                }

                if !storeManager.isPro {
                    Button("Upgrade to Pro") {
                        showPaywall = true
                    }
                }

                Button("Restore Purchases") {
                    Task { await storeManager.restorePurchases() }
                }
            }

            Section("Support") {
                NavigationLink(destination: ContactSupportView()) {
                    Label("Contact Support", systemImage: "envelope.fill")
                }

                if let url = URL(string: supportURL) {
                    Link(destination: url) {
                        Label("Help Center", systemImage: "questionmark.circle")
                    }
                }
            }

            Section("Legal") {
                if let url = URL(string: privacyURL) {
                    Link(destination: url) {
                        Label("Privacy Policy", systemImage: "hand.raised")
                    }
                }
                if let url = URL(string: termsURL) {
                    Link(destination: url) {
                        Label("Terms of Use", systemImage: "doc.text")
                    }
                }
            }

            Section {
                HStack {
                    Spacer()
                    Text("LingoLeap v1.0.0")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Spacer()
                }
            }
        }
        .navigationTitle("Settings")
        .task {
            await storeManager.loadProducts()
            await storeManager.updatePurchasedProducts()
        }
        .sheet(isPresented: $showPaywall) {
            PaywallView()
        }
    }
}
