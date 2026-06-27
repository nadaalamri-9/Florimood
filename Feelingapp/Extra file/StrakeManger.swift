//
//  StrakeManger.swift
//  Feelingapp
//
//  Created by Norah on 04/07/1447 AH.
//

import Foundation
import Combine

class StreakManager: ObservableObject {
    @Published var streak: Int = 0

    private let streakKey = "streakCount"
    private let lastDateKey = "lastStreakDate"

    init() {
        loadStreak()
    }

    func updateStreakIfNeeded() {
        let today = Calendar.current.startOfDay(for: Date())

        guard let lastDate = UserDefaults.standard.object(forKey: lastDateKey) as? Date else {
            // أول مرة
            streak = 1
            save(today)
            return
        }

        let daysDifference = Calendar.current.dateComponents([.day], from: lastDate, to: today).day ?? 0

        if daysDifference == 1 {
            streak += 1
        } else if daysDifference > 1 {
            streak = 1
        }

        save(today)
    }

    private func save(_ date: Date) {
        UserDefaults.standard.set(streak, forKey: streakKey)
        UserDefaults.standard.set(date, forKey: lastDateKey)
    }

    private func loadStreak() {
        streak = UserDefaults.standard.integer(forKey: streakKey)
    }
    var phaseImageName: String {
        switch streak {
        case 0...2:
            return  "s1"  // بذرة
        case 3...4:
            return "s2"
        case 5...6:
            return "s3"
        case 7...9:
            return "s4"
        case 10...13:
            return "s5"
        case 14...18:
            return "s6"
        case 19...24:
            return "s7"
        default:
            return "m1"   // وردة كاملة
        }
    }
   /* func debugIncreaseStreak() {
        streak += 1
        UserDefaults.standard.set(streak, forKey: "streakCount")
    }
    func resetDebugStreak() {
        streak = 0
        UserDefaults.standard.removeObject(forKey: "streakCount")
        UserDefaults.standard.removeObject(forKey: "lastStreakDate")
    }

*/
}

