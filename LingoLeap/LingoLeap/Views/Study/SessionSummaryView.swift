import SwiftUI

struct SessionSummaryView: View {
    let reviewedCount: Int
    let correctCount: Int
    let accuracy: Double
    let duration: TimeInterval
    let onDone: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            Text("Session Complete!")
                .font(.largeTitle)
                .bold()
                .foregroundStyle(.primary)

            VStack(spacing: 16) {
                SummaryRow(icon: "book.fill", title: "Cards Reviewed", value: "\(reviewedCount)")
                SummaryRow(icon: "checkmark.circle.fill", title: "Correct", value: "\(correctCount)", color: .green)
                SummaryRow(icon: "chart.pie.fill", title: "Accuracy", value: String(format: "%.0f%%", accuracy), color: accuracy >= 80 ? .green : .orange)
                SummaryRow(icon: "clock.fill", title: "Time", value: duration.formattedDuration)
            }
            .padding(20)
            .background(Color(.secondarySystemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 16))

            Button(action: onDone) {
                Text("Done")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Color.blue)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }

            Spacer()
        }
        .padding(20)
    }
}

struct SummaryRow: View {
    let icon: String
    let title: String
    let value: String
    var color: Color = .blue

    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundStyle(color)
                .frame(width: 24)
            Text(title)
                .font(.body)
                .foregroundStyle(.secondary)
            Spacer()
            Text(value)
                .font(.body)
                .bold()
                .foregroundStyle(.primary)
        }
    }
}
