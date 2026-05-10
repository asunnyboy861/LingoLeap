import SwiftUI

struct CardView: View {
    let card: VocabCard
    let isRevealed: Bool
    let onReveal: () -> Void

    @State private var rotation: Double = 0

    var body: some View {
        ZStack {
            frontView
                .opacity(rotation < 90 ? 1 : 0)
                .rotation3DEffect(.degrees(rotation), axis: (x: 0, y: 1, z: 0))

            backView
                .opacity(rotation >= 90 ? 1 : 0)
                .rotation3DEffect(.degrees(rotation + 180), axis: (x: 0, y: 1, z: 0))
        }
        .onTapGesture {
            withAnimation(.spring(duration: 0.5, bounce: 0.2)) {
                rotation = isRevealed ? 180 : 0
            }
            if !isRevealed {
                onReveal()
            }
        }
        .onChange(of: isRevealed) { _, newValue in
            withAnimation(.spring(duration: 0.5, bounce: 0.2)) {
                rotation = newValue ? 180 : 0
            }
        }
    }

    private var frontView: some View {
        VStack(spacing: 16) {
            Text(card.word)
                .font(.system(size: 28, weight: .bold))
                .foregroundStyle(.primary)

            if !card.tags.isEmpty {
                HStack(spacing: 6) {
                    ForEach(card.tags.prefix(3), id: \.self) { tag in
                        Text(tag)
                            .font(.caption)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(Color.blue.opacity(0.1))
                            .clipShape(Capsule())
                    }
                }
            }

            Text("Tap to reveal")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .padding(.top, 8)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(20)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .cardShadow()
    }

    private var backView: some View {
        VStack(spacing: 16) {
            Text(card.word)
                .font(.system(size: 22, weight: .semibold))
                .foregroundStyle(.secondary)

            Text(card.meaning)
                .font(.system(size: 20))
                .foregroundStyle(.primary)

            if !card.exampleSentence.isEmpty {
                VStack(spacing: 8) {
                    Text(card.exampleSentence)
                        .font(.body)
                        .italic()
                        .foregroundStyle(.primary)

                    if !card.exampleTranslation.isEmpty {
                        Text(card.exampleTranslation)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding(.top, 8)
                .padding(.horizontal, 12)
                .padding(.vertical, 10)
                .frame(maxWidth: .infinity)
                .background(Color(.secondarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 10))
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(20)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .cardShadow()
    }
}
