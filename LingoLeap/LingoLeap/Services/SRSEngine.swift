import Foundation

struct SM2Result {
    let interval: Int
    let repetition: Int
    let easeFactor: Double
    let nextReviewDate: Date
}

struct SRSEngine {
    static func calculateNextReview(quality: Int, interval: Int, repetition: Int, easeFactor: Double) -> SM2Result {
        let newEaseFactor: Double
        let newRepetition: Int
        let newInterval: Int

        if quality >= 3 {
            newRepetition = repetition + 1
            if newRepetition == 1 {
                newInterval = 1
            } else if newRepetition == 2 {
                newInterval = 6
            } else {
                newInterval = Int(Double(interval) * easeFactor)
            }
            newEaseFactor = max(1.3, easeFactor + (0.1 - Double(5 - quality) * (0.08 + Double(5 - quality) * 0.02)))
        } else {
            newRepetition = 0
            newInterval = 1
            newEaseFactor = max(1.3, easeFactor + (0.1 - Double(5 - quality) * (0.08 + Double(5 - quality) * 0.02)))
        }

        let nextReviewDate = Calendar.current.date(byAdding: .day, value: newInterval, to: Date()) ?? Date()

        return SM2Result(
            interval: newInterval,
            repetition: newRepetition,
            easeFactor: newEaseFactor,
            nextReviewDate: nextReviewDate
        )
    }

    static func qualityFromRating(_ rating: CardRating) -> Int {
        switch rating {
        case .again: return 0
        case .hard: return 2
        case .good: return 4
        case .easy: return 5
        }
    }
}

enum CardRating: String, CaseIterable {
    case again = "Again"
    case hard = "Hard"
    case good = "Good"
    case easy = "Easy"

    var colorHex: String {
        switch self {
        case .again: return "FF3B30"
        case .hard: return "FF9500"
        case .good: return "34C759"
        case .easy: return "007AFF"
        }
    }
}
