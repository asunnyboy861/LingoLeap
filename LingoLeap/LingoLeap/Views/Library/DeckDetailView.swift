import SwiftUI
import SwiftData

struct DeckDetailView: View {
    let deck: Deck
    @Environment(\.modelContext) private var modelContext
    @State private var editWord: VocabCard?

    var body: some View {
        List {
            ForEach(deck.cards) { card in
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Text(card.word)
                            .font(.body)
                            .bold()
                            .foregroundStyle(.primary)
                        Spacer()
                        if card.repetition >= 5 {
                            Image(systemName: "checkmark.seal.fill")
                                .foregroundStyle(.green)
                                .font(.caption)
                        }
                    }
                    Text(card.meaning)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    if !card.exampleSentence.isEmpty {
                        Text(card.exampleSentence)
                            .font(.caption)
                            .italic()
                            .foregroundStyle(.tertiary)
                    }
                }
                .padding(.vertical, 4)
                .contentShape(Rectangle())
                .onTapGesture {
                    editWord = card
                }
                .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                    Button(role: .destructive) {
                        deleteCard(card)
                    } label: {
                        Label("Delete", systemImage: "trash")
                    }
                }
            }
        }
        .navigationTitle(deck.name)
        .sheet(item: $editWord) { card in
            NavigationStack {
                EditWordView(card: card)
            }
        }
    }

    private func deleteCard(_ card: VocabCard) {
        deck.cards.removeAll { $0.id == card.id }
        modelContext.delete(card)
    }
}

struct EditWordView: View {
    let card: VocabCard
    @Environment(\.dismiss) private var dismiss
    @State private var word: String = ""
    @State private var meaning: String = ""
    @State private var exampleSentence: String = ""

    var body: some View {
        Form {
            Section("Word") {
                TextField("Word", text: $word)
            }
            Section("Meaning") {
                TextField("Meaning", text: $meaning)
            }
            Section("Example") {
                TextField("Example sentence", text: $exampleSentence)
            }
        }
        .navigationTitle("Edit Word")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("Save") {
                    card.word = word
                    card.meaning = meaning
                    card.exampleSentence = exampleSentence
                    dismiss()
                }
                .disabled(word.isEmpty || meaning.isEmpty)
            }
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") { dismiss() }
            }
        }
        .onAppear {
            word = card.word
            meaning = card.meaning
            exampleSentence = card.exampleSentence
        }
    }
}
