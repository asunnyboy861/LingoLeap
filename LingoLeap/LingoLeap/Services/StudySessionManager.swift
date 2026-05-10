import Foundation
import SwiftData

@MainActor
@Observable
final class StudySessionManager {
    var currentCards: [VocabCard] = []
    var currentIndex: Int = 0
    var isCardRevealed: Bool = false
    var reviewedCount: Int = 0
    var correctCount: Int = 0
    var sessionStartTime: Date = Date()
    var againCards: [VocabCard] = []

    var currentCard: VocabCard? {
        guard currentIndex < currentCards.count else { return nil }
        return currentCards[currentIndex]
    }

    var progress: Double {
        guard !currentCards.isEmpty else { return 0 }
        return Double(currentIndex) / Double(currentCards.count)
    }

    var isSessionComplete: Bool {
        return currentIndex >= currentCards.count && againCards.isEmpty
    }

    func startSession(modelContext: ModelContext, dailyNewCardsLimit: Int) {
        let today = Date()
        let descriptor = FetchDescriptor<VocabCard>(
            predicate: #Predicate { $0.nextReviewDate <= today }
        )
        let dueCards = (try? modelContext.fetch(descriptor)) ?? []

        let newDescriptor = FetchDescriptor<VocabCard>(
            predicate: #Predicate { $0.repetition == 0 },
            sortBy: [SortDescriptor(\.createdAt, order: .reverse)]
        )
        var newCards = (try? modelContext.fetch(newDescriptor)) ?? []
        if newCards.count > dailyNewCardsLimit {
            newCards = Array(newCards.prefix(dailyNewCardsLimit))
        }

        currentCards = dueCards + newCards
        currentIndex = 0
        isCardRevealed = false
        reviewedCount = 0
        correctCount = 0
        sessionStartTime = Date()
        againCards = []
    }

    func revealCard() {
        isCardRevealed = true
    }

    func rateCard(rating: CardRating, modelContext: ModelContext) {
        guard let card = currentCard else { return }

        let quality = SRSEngine.qualityFromRating(rating)
        let result = SRSEngine.calculateNextReview(
            quality: quality,
            interval: card.interval,
            repetition: card.repetition,
            easeFactor: card.easeFactor
        )

        card.interval = result.interval
        card.repetition = result.repetition
        card.easeFactor = result.easeFactor
        card.nextReviewDate = result.nextReviewDate

        let log = StudyLog(cardId: card.id, quality: quality)
        modelContext.insert(log)

        reviewedCount += 1
        if quality >= 3 {
            correctCount += 1
        }

        if rating == .again {
            againCards.append(card)
        }

        advanceToNextCard()
    }

    private func advanceToNextCard() {
        currentIndex += 1
        isCardRevealed = false

        if currentIndex >= currentCards.count && !againCards.isEmpty {
            currentCards.append(contentsOf: againCards)
            againCards.removeAll()
        }
    }

    var accuracy: Double {
        guard reviewedCount > 0 else { return 0 }
        return Double(correctCount) / Double(reviewedCount) * 100
    }

    var sessionDuration: TimeInterval {
        Date().timeIntervalSince(sessionStartTime)
    }
}
