import Foundation

struct StreakManager {
    static func updateStreak() {
        let defaults = UserDefaults.standard
        let today = Calendar.current.startOfDay(for: Date())
        let lastStudyDate = defaults.object(forKey: "lastStudyDate") as? Date ?? .distantPast
        let currentStreak = defaults.integer(forKey: "currentStreak")
        let streakFreezesUsed = defaults.integer(forKey: "streakFreezesUsed")

        let lastStudyDay = Calendar.current.startOfDay(for: lastStudyDate)

        if today == lastStudyDay {
            return
        }

        let daysSinceLastStudy = Calendar.current.dateComponents([.day], from: lastStudyDay, to: today).day ?? 0

        if daysSinceLastStudy == 1 {
            let newStreak = currentStreak + 1
            defaults.set(newStreak, forKey: "currentStreak")
            defaults.set(today, forKey: "lastStudyDate")
        } else if daysSinceLastStudy > 1 {
            let weekOfYear = Calendar.current.component(.weekOfYear, from: lastStudyDay)
            let currentWeek = Calendar.current.component(.weekOfYear, from: today)
            let freezesAvailable = 2

            if currentWeek == weekOfYear && streakFreezesUsed < freezesAvailable {
                defaults.set(streakFreezesUsed + 1, forKey: "streakFreezesUsed")
            } else {
                defaults.set(0, forKey: "currentStreak")
            }
            defaults.set(today, forKey: "lastStudyDate")
        }
    }

    static func getCurrentStreak() -> Int {
        let defaults = UserDefaults.standard
        let lastStudyDate = defaults.object(forKey: "lastStudyDate") as? Date ?? .distantPast
        let today = Calendar.current.startOfDay(for: Date())
        let lastDay = Calendar.current.startOfDay(for: lastStudyDate)
        let daysSince = Calendar.current.dateComponents([.day], from: lastDay, to: today).day ?? 0

        if daysSince > 1 {
            return 0
        }
        return defaults.integer(forKey: "currentStreak")
    }
}
