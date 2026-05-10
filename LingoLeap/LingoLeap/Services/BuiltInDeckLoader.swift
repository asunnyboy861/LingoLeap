import Foundation

struct BuiltInDeckInfo: Identifiable, Codable {
    let id: String
    let name: String
    let languageCode: String
    let topic: String
    let fileName: String
    let cardCount: Int
}

struct BuiltInDeckLoader {
    static let decks: [BuiltInDeckInfo] = [
        BuiltInDeckInfo(id: "es_travel", name: "Spanish Travel", languageCode: "es", topic: "Travel", fileName: "spanish_travel", cardCount: 50),
        BuiltInDeckInfo(id: "es_daily", name: "Spanish Daily", languageCode: "es", topic: "Daily", fileName: "spanish_daily", cardCount: 50),
        BuiltInDeckInfo(id: "fr_travel", name: "French Travel", languageCode: "fr", topic: "Travel", fileName: "french_travel", cardCount: 50),
        BuiltInDeckInfo(id: "fr_daily", name: "French Daily", languageCode: "fr", topic: "Daily", fileName: "french_daily", cardCount: 50),
        BuiltInDeckInfo(id: "de_travel", name: "German Travel", languageCode: "de", topic: "Travel", fileName: "german_travel", cardCount: 50),
        BuiltInDeckInfo(id: "de_daily", name: "German Daily", languageCode: "de", topic: "Daily", fileName: "german_daily", cardCount: 50),
        BuiltInDeckInfo(id: "ja_jlpt_n5", name: "Japanese JLPT N5", languageCode: "ja", topic: "Exam", fileName: "japanese_jlpt_n5", cardCount: 50),
        BuiltInDeckInfo(id: "ko_daily", name: "Korean Daily", languageCode: "ko", topic: "Daily", fileName: "korean_daily", cardCount: 50)
    ]

    struct DeckJSON: Codable {
        let name: String
        let languageCode: String
        let topic: String
        let cards: [CardJSON]
    }

    struct CardJSON: Codable {
        let word: String
        let meaning: String
        let exampleSentence: String
        let exampleTranslation: String
        let difficulty: Int
        let tags: [String]
    }

    static func loadDeck(fileName: String) -> DeckJSON? {
        guard let url = Bundle.main.url(forResource: fileName, withExtension: "json", subdirectory: "Decks") else {
            return nil
        }
        guard let data = try? Data(contentsOf: url) else {
            return nil
        }
        return try? JSONDecoder().decode(DeckJSON.self, from: data)
    }
}
