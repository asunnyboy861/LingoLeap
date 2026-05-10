import Foundation
import SwiftData

@Model
final class VocabCard {
    var id: UUID = UUID()
    var word: String = ""
    var meaning: String = ""
    var exampleSentence: String = ""
    var exampleTranslation: String = ""
    var languageCode: String = "en"
    var difficulty: Int = 0
    var tags: [String] = []
    var interval: Int = 0
    var repetition: Int = 0
    var easeFactor: Double = 2.5
    var nextReviewDate: Date = Date()
    var createdAt: Date = Date()
    var deckId: UUID = UUID()
    var isCustom: Bool = false

    init(word: String, meaning: String, exampleSentence: String = "", exampleTranslation: String = "", languageCode: String = "en", difficulty: Int = 0, tags: [String] = [], deckId: UUID = UUID(), isCustom: Bool = false) {
        self.id = UUID()
        self.word = word
        self.meaning = meaning
        self.exampleSentence = exampleSentence
        self.exampleTranslation = exampleTranslation
        self.languageCode = languageCode
        self.difficulty = difficulty
        self.tags = tags
        self.interval = 0
        self.repetition = 0
        self.easeFactor = 2.5
        self.nextReviewDate = Date()
        self.createdAt = Date()
        self.deckId = deckId
        self.isCustom = isCustom
    }
}
