import Foundation
import SwiftData

@Model
final class StudyLog {
    var id: UUID = UUID()
    var cardId: UUID = UUID()
    var quality: Int = 0
    var responseTime: Double = 0
    var timestamp: Date = Date()

    init(cardId: UUID, quality: Int, responseTime: Double = 0) {
        self.id = UUID()
        self.cardId = cardId
        self.quality = quality
        self.responseTime = responseTime
        self.timestamp = Date()
    }
}
