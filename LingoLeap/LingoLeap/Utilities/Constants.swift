import Foundation

enum Constants {
    static let appName = "LingoLeap"
    static let bundleId = "com.zzoutuo.LingoLeap"
    static let freeTierCustomCardLimit = 50
    static let defaultDailyNewCardsLimit = 20
    static let defaultReminderHour = 9
    static let defaultReminderMinute = 0

    enum UserDefaultsKeys {
        static let hasCompletedOnboarding = "hasCompletedOnboarding"
        static let selectedLanguage = "selectedLanguage"
        static let dailyNewCardsLimit = "dailyNewCardsLimit"
        static let reminderEnabled = "reminderEnabled"
        static let reminderHour = "reminderHour"
        static let reminderMinute = "reminderMinute"
        static let currentStreak = "currentStreak"
        static let lastStudyDate = "lastStudyDate"
        static let streakFreezesUsed = "streakFreezesUsed"
    }

    enum Colors {
        static let primary = "007AFF"
        static let primaryDark = "0A84FF"
        static let secondary = "FF9500"
        static let success = "34C759"
        static let warning = "FF3B30"
        static let background = "FFFFFF"
        static let backgroundDark = "000000"
        static let secondaryBackground = "F2F2F7"
        static let secondaryBackgroundDark = "1C1C1E"
        static let text = "1C1C1E"
        static let textDark = "FFFFFF"
    }
}
