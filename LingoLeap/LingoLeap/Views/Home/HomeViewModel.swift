import SwiftUI
import SwiftData

@MainActor
@Observable
final class HomeViewModel {
    var masteredCount: Int = 0
    var streakDays: Int = 0
    var accuracy: Double = 0
    var dueCardCount: Int = 0
    var todayReviewed: Int = 0

    func loadStats(modelContext: ModelContext) {
        let allCards = (try? modelContext.fetch(FetchDescriptor<VocabCard>())) ?? []
        masteredCount = allCards.filter { $0.repetition >= 5 }.count

        streakDays = StreakManager.getCurrentStreak()

        let today = Calendar.current.startOfDay(for: Date())
        let todayLogs = (try? modelContext.fetch(FetchDescriptor<StudyLog>(
            predicate: #Predicate { $0.timestamp >= today }
        ))) ?? []
        todayReviewed = todayLogs.count
        let correctLogs = todayLogs.filter { $0.quality >= 3 }.count
        accuracy = todayReviewed > 0 ? Double(correctLogs) / Double(todayReviewed) * 100 : 0

        dueCardCount = allCards.filter { $0.nextReviewDate <= Date() }.count
    }
}
