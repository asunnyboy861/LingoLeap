import Foundation
import SwiftData

@Model
final class Deck {
    var id: UUID = UUID()
    var name: String = ""
    var languageCode: String = "en"
    var topic: String = ""
    var isBuiltIn: Bool = false
    var isDownloaded: Bool = false
    var createdAt: Date = Date()
    var cards: [VocabCard] = []

    init(name: String, languageCode: String = "en", topic: String = "", isBuiltIn: Bool = false, isDownloaded: Bool = false) {
        self.id = UUID()
        self.name = name
        self.languageCode = languageCode
        self.topic = topic
        self.isBuiltIn = isBuiltIn
        self.isDownloaded = isDownloaded
        self.createdAt = Date()
        self.cards = []
    }

    var dueCardCount: Int {
        cards.filter { $0.nextReviewDate <= Date() }.count
    }

    var newCardCount: Int {
        cards.filter { $0.repetition == 0 }.count
    }
}
