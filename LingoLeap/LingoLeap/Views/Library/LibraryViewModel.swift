import SwiftUI
import SwiftData

@MainActor
@Observable
final class LibraryViewModel {
    var builtInDecks: [BuiltInDeckInfo] = BuiltInDeckLoader.decks
    var searchText: String = ""
    var downloadedDeckIds: Set<String> = []

    var filteredDecks: [BuiltInDeckInfo] {
        if searchText.isEmpty {
            return builtInDecks
        }
        return builtInDecks.filter {
            $0.name.localizedCaseInsensitiveContains(searchText) ||
            $0.languageCode.localizedCaseInsensitiveContains(searchText) ||
            $0.topic.localizedCaseInsensitiveContains(searchText)
        }
    }

    func loadDownloadedDecks(modelContext: ModelContext) {
        let descriptor = FetchDescriptor<Deck>(predicate: #Predicate { $0.isBuiltIn == true && $0.isDownloaded == true })
        let decks = (try? modelContext.fetch(descriptor)) ?? []
        downloadedDeckIds = Set(decks.map { $0.name })
    }

    func downloadDeck(_ info: BuiltInDeckInfo, modelContext: ModelContext) {
        guard let deckData = BuiltInDeckLoader.loadDeck(fileName: info.fileName) else { return }

        let deck = Deck(name: deckData.name, languageCode: deckData.languageCode, topic: deckData.topic, isBuiltIn: true, isDownloaded: true)
        modelContext.insert(deck)

        for cardData in deckData.cards {
            let card = VocabCard(
                word: cardData.word,
                meaning: cardData.meaning,
                exampleSentence: cardData.exampleSentence,
                exampleTranslation: cardData.exampleTranslation,
                languageCode: deckData.languageCode,
                difficulty: cardData.difficulty,
                tags: cardData.tags,
                deckId: deck.id
            )
            modelContext.insert(card)
            deck.cards.append(card)
        }

        downloadedDeckIds.insert(info.name)
    }

    func customCardCount(modelContext: ModelContext) -> Int {
        let descriptor = FetchDescriptor<VocabCard>(predicate: #Predicate { $0.isCustom == true })
        return (try? modelContext.fetchCount(descriptor)) ?? 0
    }
}
