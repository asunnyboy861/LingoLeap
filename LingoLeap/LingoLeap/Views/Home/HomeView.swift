import SwiftUI
import SwiftData

struct HomeView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var viewModel = HomeViewModel()
    @State private var showStudy = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    heroSection

                    statsGrid

                    if viewModel.dueCardCount > 0 {
                        startStudyButton
                    }
                }
                .padding(20)
            }
            .navigationTitle("LingoLeap")
            .onAppear {
                viewModel.loadStats(modelContext: modelContext)
            }
            .refreshable {
                viewModel.loadStats(modelContext: modelContext)
            }
        }
    }

    private var heroSection: some View {
        VStack(spacing: 8) {
            if viewModel.streakDays > 0 {
                HStack(spacing: 6) {
                    Image(systemName: "flame.fill")
                        .foregroundStyle(.orange)
                    Text("\(viewModel.streakDays) day streak")
                        .font(.headline)
                        .foregroundStyle(.secondary)
                }
            }

            Text("\(viewModel.dueCardCount)")
                .font(.system(size: 48, weight: .bold))
                .foregroundStyle(.blue)
            Text("cards due for review")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 24)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    private var statsGrid: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
            StatCard(icon: "book.fill", title: "Mastered", value: "\(viewModel.masteredCount)", color: .green)
            StatCard(icon: "target", title: "Accuracy", value: String(format: "%.0f%%", viewModel.accuracy), color: .blue)
            StatCard(icon: "checkmark.circle.fill", title: "Today", value: "\(viewModel.todayReviewed)", color: .orange)
            StatCard(icon: "flame.fill", title: "Streak", value: "\(viewModel.streakDays)", color: .red)
        }
    }

    private var startStudyButton: some View {
        Button {
            showStudy = true
        } label: {
            HStack {
                Image(systemName: "play.fill")
                Text("Start Study Session")
            }
            .font(.headline)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(Color.blue)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
}

struct StatCard: View {
    let icon: String
    let title: String
    let value: String
    let color: Color

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(color)
            Text(value)
                .font(.title2)
                .bold()
                .foregroundStyle(.primary)
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
