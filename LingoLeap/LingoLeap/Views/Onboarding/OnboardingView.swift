import SwiftUI

struct OnboardingView: View {
    @State private var viewModel = OnboardingViewModel()
    let onComplete: () -> Void

    var body: some View {
        TabView(selection: $viewModel.currentStep) {
            welcomePage.tag(0)
            languagePage.tag(1)
            topicPage.tag(2)
        }
        .tabViewStyle(.page(indexDisplayMode: .always))
        .indexViewStyle(.page(backgroundDisplayMode: .always))
    }

    private var welcomePage: some View {
        VStack(spacing: 24) {
            Spacer()
            Image(systemName: "book.fill")
                .font(.system(size: 64))
                .foregroundStyle(.blue)
            Text("Welcome to LingoLeap")
                .font(.largeTitle)
                .bold()
                .multilineTextAlignment(.center)
            Text("Learn vocabulary effectively with\nspaced repetition — no ads, no limits.")
                .font(.body)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            Spacer()
            Button("Get Started") {
                withAnimation { viewModel.currentStep = 1 }
            }
            .font(.headline)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(Color.blue)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .padding(.horizontal, 20)
            Spacer()
        }
    }

    private var languagePage: some View {
        VStack(spacing: 20) {
            Text("Choose Your Language")
                .font(.title2)
                .bold()
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                ForEach(viewModel.languages, id: \.1) { name, code, flag in
                    Button {
                        viewModel.selectedLanguage = code
                        withAnimation { viewModel.currentStep = 2 }
                    } label: {
                        VStack(spacing: 8) {
                            Text(flag)
                                .font(.system(size: 40))
                            Text(name)
                                .font(.body)
                                .foregroundStyle(.primary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(viewModel.selectedLanguage == code ? Color.blue.opacity(0.15) : Color(.secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(viewModel.selectedLanguage == code ? Color.blue : Color.clear, lineWidth: 2)
                        )
                    }
                }
            }
            .padding(.horizontal, 20)
            Spacer()
        }
        .padding(.top, 40)
    }

    private var topicPage: some View {
        VStack(spacing: 20) {
            Text("Pick a Topic")
                .font(.title2)
                .bold()
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                ForEach(viewModel.topics, id: \.0) { name, icon in
                    Button {
                        viewModel.selectedTopic = name
                        viewModel.completeOnboarding()
                        onComplete()
                    } label: {
                        VStack(spacing: 8) {
                            Image(systemName: icon)
                                .font(.title)
                                .foregroundStyle(.blue)
                            Text(name)
                                .font(.body)
                                .foregroundStyle(.primary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 20)
                        .background(Color(.secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }
            }
            .padding(.horizontal, 20)
            Spacer()
        }
        .padding(.top, 40)
    }
}
