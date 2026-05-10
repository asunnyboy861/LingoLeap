import SwiftUI
import SwiftData

struct ProfileView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var viewModel = ProfileViewModel()
    @State private var showPaywall = false

    var body: some View {
        NavigationStack {
            List {
                Section("Overview") {
                    ProfileStatRow(icon: "book.fill", title: "Total Words", value: "\(viewModel.totalWords)", color: .blue)
                    ProfileStatRow(icon: "checkmark.seal.fill", title: "Mastered", value: "\(viewModel.masteredWords)", color: .green)
                    ProfileStatRow(icon: "arrow.triangle.2.circlepath", title: "Total Reviews", value: "\(viewModel.totalReviews)", color: .orange)
                    ProfileStatRow(icon: "flame.fill", title: "Streak", value: "\(viewModel.streakDays) days", color: .red)
                }

                Section {
                    Button {
                        showPaywall = true
                    } label: {
                        HStack {
                            Image(systemName: "crown.fill")
                                .foregroundStyle(.yellow)
                            Text("Upgrade to Pro")
                                .foregroundStyle(.primary)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                }

                Section {
                    NavigationLink(destination: SettingsView()) {
                        Label("Settings", systemImage: "gear")
                    }
                }
            }
            .navigationTitle("Profile")
            .onAppear {
                viewModel.loadStats(modelContext: modelContext)
            }
            .sheet(isPresented: $showPaywall) {
                PaywallView()
            }
        }
    }
}

struct ProfileStatRow: View {
    let icon: String
    let title: String
    let value: String
    let color: Color

    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundStyle(color)
                .frame(width: 24)
            Text(title)
                .foregroundStyle(.secondary)
            Spacer()
            Text(value)
                .bold()
                .foregroundStyle(.primary)
        }
    }
}
