import SwiftUI

@MainActor
@Observable
final class SettingsViewModel {
    var dailyNewCardsLimit: Int = UserDefaults.standard.integer(forKey: Constants.UserDefaultsKeys.dailyNewCardsLimit)
    var reminderEnabled: Bool = UserDefaults.standard.bool(forKey: Constants.UserDefaultsKeys.reminderEnabled)
    var reminderHour: Int = UserDefaults.standard.integer(forKey: Constants.UserDefaultsKeys.reminderHour)
    var reminderMinute: Int = UserDefaults.standard.integer(forKey: Constants.UserDefaultsKeys.reminderMinute)

    init() {
        if dailyNewCardsLimit == 0 { dailyNewCardsLimit = Constants.defaultDailyNewCardsLimit }
        if reminderHour == 0 && reminderMinute == 0 {
            reminderHour = Constants.defaultReminderHour
            reminderMinute = Constants.defaultReminderMinute
        }
    }

    var reminderDate: Binding<Date> {
        Binding(
            get: {
                var components = DateComponents()
                components.hour = self.reminderHour
                components.minute = self.reminderMinute
                return Calendar.current.date(from: components) ?? Date()
            },
            set: { newDate in
                let components = Calendar.current.dateComponents([.hour, .minute], from: newDate)
                self.reminderHour = components.hour ?? Constants.defaultReminderHour
                self.reminderMinute = components.minute ?? Constants.defaultReminderMinute
            }
        )
    }

    func saveDailyLimit() {
        UserDefaults.standard.set(dailyNewCardsLimit, forKey: Constants.UserDefaultsKeys.dailyNewCardsLimit)
    }

    func toggleReminder() {
        UserDefaults.standard.set(reminderEnabled, forKey: Constants.UserDefaultsKeys.reminderEnabled)
        if reminderEnabled {
            NotificationManager.scheduleDailyReminder(at: reminderHour, minute: reminderMinute)
        } else {
            NotificationManager.cancelReminder()
        }
    }

    func saveReminderTime() {
        UserDefaults.standard.set(reminderHour, forKey: Constants.UserDefaultsKeys.reminderHour)
        UserDefaults.standard.set(reminderMinute, forKey: Constants.UserDefaultsKeys.reminderMinute)
        if reminderEnabled {
            NotificationManager.scheduleDailyReminder(at: reminderHour, minute: reminderMinute)
        }
    }
}
