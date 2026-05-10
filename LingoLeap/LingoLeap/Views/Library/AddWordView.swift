import SwiftUI
import SwiftData

struct AddWordView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @AppStorage("selectedLanguage") private var languageCode = "en"
    @State private var word = ""
    @State private var meaning = ""
    @State private var exampleSentence = ""
    @State private var exampleTranslation = ""
    @State private var showLimitAlert = false

    private var isPro: Bool {
        UserDefaults.standard.bool(forKey: "isPro")
    }

    private var customCardCount: Int {
        let descriptor = FetchDescriptor<VocabCard>(predicate: #Predicate { $0.isCustom == true })
        return (try? modelContext.fetchCount(descriptor)) ?? 0
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Word") {
                    TextField("Word *", text: $word)
                }
                Section("Meaning") {
                    TextField("Meaning *", text: $meaning)
                }
                Section("Example (Optional)") {
                    TextField("Example sentence", text: $exampleSentence)
                    TextField("Translation", text: $exampleTranslation)
                }
            }
            .navigationTitle("Add Word")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveWord()
                    }
                    .disabled(word.isEmpty || meaning.isEmpty)
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
            .alert("Free Tier Limit", isPresented: $showLimitAlert) {
                Button("OK", role: .cancel) {}
            } message: {
                Text("You've reached the 50 custom word limit. Upgrade to Pro for unlimited custom words.")
            }
        }
    }

    private func saveWord() {
        if !isPro && customCardCount >= Constants.freeTierCustomCardLimit {
            showLimitAlert = true
            return
        }

        let card = VocabCard(
            word: word,
            meaning: meaning,
            exampleSentence: exampleSentence,
            exampleTranslation: exampleTranslation,
            languageCode: languageCode,
            isCustom: true
        )
        modelContext.insert(card)
        dismiss()
    }
}
