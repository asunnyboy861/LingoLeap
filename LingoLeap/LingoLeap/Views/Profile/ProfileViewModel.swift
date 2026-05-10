import SwiftUI
import SwiftData

@MainActor
@Observable
final class ProfileViewModel {
    var totalWords: Int = 0
    var masteredWords: Int = 0
    var totalReviews: Int = 0
    var streakDays: Int = 0

    func loadStats(modelContext: ModelContext) {
        let allCards = (try? modelContext.fetch(FetchDescriptor<VocabCard>())) ?? []
        totalWords = allCards.count
        masteredWords = allCards.filter { $0.repetition >= 5 }.count
        totalReviews = (try? modelContext.fetchCount(FetchDescriptor<StudyLog>())) ?? 0
        streakDays = StreakManager.getCurrentStreak()
    }
}
