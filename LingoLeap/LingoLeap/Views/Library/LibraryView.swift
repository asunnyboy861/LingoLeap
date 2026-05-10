import SwiftUI
import SwiftData

struct LibraryView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var viewModel = LibraryViewModel()
    @State private var showAddWord = false
    @Query(filter: #Predicate<Deck> { $0.isDownloaded == true }, sort: \Deck.name) private var myDecks: [Deck]

    var body: some View {
        NavigationStack {
            List {
                Section("My Decks") {
                    ForEach(myDecks) { deck in
                        NavigationLink(destination: DeckDetailView(deck: deck)) {
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(deck.name)
                                        .font(.body)
                                        .foregroundStyle(.primary)
                                    Text("\(deck.cards.count) cards")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                                Spacer()
                                if deck.dueCardCount > 0 {
                                    Text("\(deck.dueCardCount) due")
                                        .font(.caption)
                                        .padding(.horizontal, 8)
                                        .padding(.vertical, 4)
                                        .background(Color.blue.opacity(0.1))
                                        .foregroundStyle(.blue)
                                        .clipShape(Capsule())
                                }
                            }
                            .padding(.vertical, 4)
                        }
                    }
                }

                Section("Built-in Decks") {
                    ForEach(viewModel.filteredDecks) { deck in
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(deck.name)
                                    .font(.body)
                                    .foregroundStyle(.primary)
                                Text("\(deck.cardCount) cards · \(deck.topic)")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            Spacer()
                            if viewModel.downloadedDeckIds.contains(deck.name) {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundStyle(.green)
                            } else {
                                Button("Download") {
                                    viewModel.downloadDeck(deck, modelContext: modelContext)
                                }
                                .font(.caption)
                                .buttonStyle(.bordered)
                            }
                        }
                        .padding(.vertical, 4)
                    }
                }

                Section {
                    Button {
                        showAddWord = true
                    } label: {
                        Label("Add Custom Word", systemImage: "plus.circle.fill")
                    }
                }
            }
            .searchable(text: $viewModel.searchText, prompt: "Search decks")
            .navigationTitle("Library")
            .onAppear {
                viewModel.loadDownloadedDecks(modelContext: modelContext)
            }
            .sheet(isPresented: $showAddWord) {
                AddWordView()
            }
        }
    }
}
