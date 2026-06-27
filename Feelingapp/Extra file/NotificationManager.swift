import Foundation
import UserNotifications

final class NotificationManager: NSObject, UNUserNotificationCenterDelegate {
    
    static let shared = NotificationManager()
    
    private override init() {
        super.init()
        UNUserNotificationCenter.current().delegate = self
    }
    
    private let reminderID = "daily_mood_reminder"
    
    // MARK: - Permission
    
    func requestPermission() {
        UNUserNotificationCenter.current().requestAuthorization(
            options: [.alert, .sound, .badge]
        ) { granted, error in
            if let error = error {
                print("Notification permission error: \(error.localizedDescription)")
                return
            }
            print(granted ? "Notification permission granted ✅" : "Notification permission denied ❌")
        }
    }
    
    // MARK: - Daily Reminder (One notification)
    
    func scheduleDailyReminder(hour: Int = 21, minute: Int = 0) {
        
        // Remove previous reminder to avoid duplicates
        UNUserNotificationCenter.current()
            .removePendingNotificationRequests(withIdentifiers: [reminderID])
        
        let content = UNMutableNotificationContent()
        content.title = "Don't let your flower fade🌸"
        content.body = "Note your mood."
        content.sound = .default
        content.badge = 1
        
        var dateComponents = DateComponents()
        dateComponents.hour = hour
        dateComponents.minute = minute
        
        let trigger = UNCalendarNotificationTrigger(
            dateMatching: dateComponents,
            repeats: true
        )
        
        let request = UNNotificationRequest(
            identifier: reminderID,
            content: content,
            trigger: trigger
        )
        
        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Failed to schedule daily reminder: \(error.localizedDescription)")
            } else {
                print("Daily reminder scheduled ✅ \(hour):\(String(format: "%02d", minute))")
            }
        }
    }
    
    // MARK: - Test Notification (for debugging)
    
    func scheduleTestNotification(seconds: TimeInterval = 10) {
        
        let content = UNMutableNotificationContent()
        content.title = "Don't let your flower fade🌸"
        content.body = "Note your mood."
        content.sound = .default
        
        let trigger = UNTimeIntervalNotificationTrigger(
            timeInterval: max(1, seconds),
            repeats: false
        )
        
        let request = UNNotificationRequest(
            identifier: "test_notification",
            content: content,
            trigger: trigger
        )  
        
        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Failed to schedule test notification: \(error.localizedDescription)")
            } else {
                print("Test notification scheduled ✅ in \(Int(seconds))s")
            }
        }
    }
    
    // MARK: - Show notifications while app is open ✅
    
    func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        willPresent notification: UNNotification,
        withCompletionHandler completionHandler:
        @escaping (UNNotificationPresentationOptions) -> Void
    ) {
        completionHandler([.banner, .sound])
    }
}
