import SwiftUI
import SwiftData

struct StudySessionView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var viewModel = StudySessionManager()
    @AppStorage("dailyNewCardsLimit") private var dailyNewCardsLimit = Constants.defaultDailyNewCardsLimit
    @State private var showSummary = false

    var body: some View {
        Group {
            if showSummary {
                SessionSummaryView(
                    reviewedCount: viewModel.reviewedCount,
                    correctCount: viewModel.correctCount,
                    accuracy: viewModel.accuracy,
                    duration: viewModel.sessionDuration,
                    onDone: { showSummary = false }
                )
            } else if viewModel.currentCard != nil {
                studyContent
            } else {
                emptyState
            }
        }
        .onAppear {
            viewModel.startSession(modelContext: modelContext, dailyNewCardsLimit: dailyNewCardsLimit)
        }
    }

    private var studyContent: some View {
        VStack(spacing: 20) {
            ProgressView(value: viewModel.progress)
                .tint(.blue)

            if let card = viewModel.currentCard {
                CardView(
                    card: card,
                    isRevealed: viewModel.isCardRevealed,
                    onReveal: { viewModel.revealCard() }
                )
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }

            if viewModel.isCardRevealed {
                ratingButtons
            }
        }
        .padding(20)
    }

    private var ratingButtons: some View {
        HStack(spacing: 12) {
            ForEach(CardRating.allCases, id: \.self) { rating in
                Button {
                    viewModel.rateCard(rating: rating, modelContext: modelContext)
                    if viewModel.isSessionComplete {
                        StreakManager.updateStreak()
                        showSummary = true
                    }
                } label: {
                    VStack(spacing: 4) {
                        Text(rating.rawValue)
                            .font(.system(size: 15, weight: .medium))
                            .foregroundStyle(.white)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(Color(hex: rating.colorHex))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
        }
    }

    private var emptyState: some View {
        ContentUnavailableView(
            "No Cards Due",
            systemImage: "checkmark.circle",
            description: Text("Great job! You've reviewed all due cards. Come back later.")
        )
    }
}
