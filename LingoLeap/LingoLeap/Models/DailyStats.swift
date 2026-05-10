import Foundation
import SwiftData

@Model
final class DailyStats {
    var id: UUID = UUID()
    var date: Date = Date()
    var cardsReviewed: Int = 0
    var newCardsLearned: Int = 0
    var correctRate: Double = 0

    init(date: Date = Date()) {
        self.id = UUID()
        self.date = Calendar.current.startOfDay(for: date)
        self.cardsReviewed = 0
        self.newCardsLearned = 0
        self.correctRate = 0
    }
}
