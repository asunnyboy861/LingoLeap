import SwiftUI

struct ContactSupportView: View {
    @State private var selectedSubject: String = "General"
    @State private var customSubject: String = ""
    @State private var name: String = ""
    @State private var email: String = ""
    @State private var message: String = ""
    @State private var isSubmitting = false
    @State private var showSuccess = false
    @State private var showError = false
    @State private var errorMessage = ""

    private let subjects = ["General", "Feature Suggestion", "Bug Report", "Usage Question", "Performance Issue", "UI Improvement", "Other"]

    private let backendURL = "https://feedback-board.iocompile67692.workers.dev"

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                subjectSection

                if selectedSubject == "Other" {
                    TextField("Custom subject", text: $customSubject)
                        .textFieldStyle(.roundedBorder)
                        .padding(.horizontal, 20)
                }

                TextField("Name *", text: $name)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal, 20)

                TextField("Email *", text: $email)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .padding(.horizontal, 20)

                TextEditor(text: $message)
                    .frame(minHeight: 120)
                    .padding(12)
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color(.separator), lineWidth: 1)
                    )
                    .padding(.horizontal, 20)
                    .overlay(alignment: .topLeading) {
                        if message.isEmpty {
                            Text("Message *")
                                .foregroundStyle(.tertiary)
                                .padding(.top, 20)
                                .padding(.leading, 28)
                                .allowsHitTesting(false)
                        }
                    }

                Button {
                    submitFeedback()
                } label: {
                    if isSubmitting {
                        ProgressView()
                            .foregroundStyle(.white)
                    } else {
                        Text("Submit")
                            .font(.headline)
                            .foregroundStyle(.white)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(canSubmit ? Color.blue : Color.gray)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .padding(.horizontal, 20)
                .disabled(!canSubmit || isSubmitting)
            }
            .padding(.vertical, 16)
        }
        .navigationTitle("Contact Support")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Thank You!", isPresented: $showSuccess) {
            Button("OK") {
                name = ""
                email = ""
                message = ""
                customSubject = ""
                selectedSubject = "General"
            }
        } message: {
            Text("Your feedback has been submitted successfully.")
        }
        .alert("Error", isPresented: $showError) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(errorMessage)
        }
    }

    private var subjectSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Subject")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .padding(.horizontal, 20)

            FlowLayout(spacing: 8) {
                ForEach(subjects, id: \.self) { subject in
                    Button {
                        selectedSubject = subject
                    } label: {
                        Text(subject)
                            .font(.subheadline)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(selectedSubject == subject ? Color.blue : Color(.secondarySystemBackground))
                            .foregroundStyle(selectedSubject == subject ? .white : .primary)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                }
            }
            .padding(.horizontal, 20)
        }
    }

    private var canSubmit: Bool {
        !name.isEmpty &&
        !email.isEmpty &&
        !message.isEmpty &&
        (selectedSubject != "Other" || !customSubject.isEmpty)
    }

    private func submitFeedback() {
        isSubmitting = true

        let subjectValue = selectedSubject == "Other" ? customSubject : selectedSubject

        let requestBody: [String: String] = [
            "name": name,
            "email": email,
            "subject": subjectValue,
            "message": message,
            "app_name": "LingoLeap"
        ]

        guard let url = URL(string: "\(backendURL)/api/feedback") else {
            isSubmitting = false
            errorMessage = "Invalid server URL"
            showError = true
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        do {
            request.httpBody = try JSONEncoder().encode(requestBody)
        } catch {
            isSubmitting = false
            errorMessage = "Failed to encode request"
            showError = true
            return
        }

        URLSession.shared.dataTask(with: request) { data, response, error in
            DispatchQueue.main.async {
                isSubmitting = false
                if let error = error {
                    errorMessage = error.localizedDescription
                    showError = true
                    return
                }
                if let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 {
                    showSuccess = true
                } else {
                    errorMessage = "Server error. Please try again."
                    showError = true
                }
            }
        }.resume()
    }
}

struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = arrange(proposal: proposal, subviews: subviews)
        return result.size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = arrange(proposal: proposal, subviews: subviews)
        for (index, position) in result.positions.enumerated() {
            subviews[index].place(at: CGPoint(x: bounds.minX + position.x, y: bounds.minY + position.y), proposal: .unspecified)
        }
    }

    private func arrange(proposal: ProposedViewSize, subviews: Subviews) -> (size: CGSize, positions: [CGPoint]) {
        let maxWidth = proposal.width ?? .infinity
        var positions: [CGPoint] = []
        var currentX: CGFloat = 0
        var currentY: CGFloat = 0
        var rowHeight: CGFloat = 0
        var maxX: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if currentX + size.width > maxWidth, currentX > 0 {
                currentX = 0
                currentY += rowHeight + spacing
                rowHeight = 0
            }
            positions.append(CGPoint(x: currentX, y: currentY))
            rowHeight = max(rowHeight, size.height)
            currentX += size.width + spacing
            maxX = max(maxX, currentX)
        }

        return (CGSize(width: maxX, height: currentY + rowHeight), positions)
    }
}
