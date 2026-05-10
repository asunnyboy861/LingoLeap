import SwiftUI

@MainActor
@Observable
final class OnboardingViewModel {
    var currentStep = 0
    var selectedLanguage: String = ""
    var selectedTopic: String = ""

    let languages = [
        ("Spanish", "es", "🇪🇸"),
        ("French", "fr", "🇫🇷"),
        ("German", "de", "🇩🇪"),
        ("Japanese", "ja", "🇯🇵"),
        ("Korean", "ko", "🇰🇷"),
        ("Italian", "it", "🇮🇹")
    ]

    let topics = [
        ("Travel", "plane.departure"),
        ("Business", "briefcase.fill"),
        ("Daily Life", "sunrise.fill"),
        ("Exam Prep", "graduationcap.fill")
    ]

    func completeOnboarding() {
        UserDefaults.standard.set(true, forKey: Constants.UserDefaultsKeys.hasCompletedOnboarding)
        UserDefaults.standard.set(selectedLanguage, forKey: Constants.UserDefaultsKeys.selectedLanguage)
    }
}
