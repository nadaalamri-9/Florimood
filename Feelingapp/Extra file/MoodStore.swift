//
//  MoodStore.swift
//  Feelingapp
//
//  Created by Norah on 07/07/1447 AH.
//

import Foundation
import UIKit
import Combine

final class MoodStore: ObservableObject {

    @Published private(set) var moods: [String: Mood] = [:]
    @Published private(set) var diaries: [String: String] = [:]
    @Published private(set) var imagesBase64: [String: String] = [:]

    private let moodsKey = "moodsByDateJSON"
    private let diaryKey = "diaryByDateJSON"
    private let imageKey = "memoryImageByDateJSON"

    init() { loadAll() }

    // MARK: - Public

    func mood(for date: Date) -> Mood {
        moods[key(for: date)] ?? .none
    }

    /// حفظ الشعور لأول مرة فقط (من الصفحة الرئيسية)
    func setMood(_ mood: Mood, for date: Date) {
        let k = key(for: date)

        // إذا كان فيه مزاج محفوظ مسبقًا، لا تغيّره
        if moods[k] != nil {
            return
        }

        moods[k] = mood
        saveMoods()
        objectWillChange.send()
    }

    /// تعديل الشعور (يُستخدم فقط من DayReflectionSheet)
    func updateMood(_ mood: Mood, for date: Date) {
        let k = key(for: date)
        moods[k] = mood
        saveMoods()
        objectWillChange.send()
    }

    func diary(for date: Date) -> String {
        diaries[key(for: date)] ?? ""
    }

    func setDiary(_ text: String, for date: Date) {
        diaries[key(for: date)] = text
        saveDiaries()
        objectWillChange.send()
    }

    func image(for date: Date) -> UIImage? {
        guard let base64 = imagesBase64[key(for: date)],
              let data = Data(base64Encoded: base64)
        else { return nil }
        return UIImage(data: data)
    }

    func setImage(_ image: UIImage?, for date: Date) {
        let k = key(for: date)
        if let image,
           let data = image.jpegData(compressionQuality: 0.8) {
            imagesBase64[k] = data.base64EncodedString()
        } else {
            imagesBase64.removeValue(forKey: k)
        }
        saveImages()
        objectWillChange.send()
    }

    // MARK: - Persistence

    private func loadAll() {
        moods = loadDict(forKey: moodsKey) ?? [:]
        diaries = loadDict(forKey: diaryKey) ?? [:]
        imagesBase64 = loadDict(forKey: imageKey) ?? [:]
    }

    private func saveMoods() { saveDict(moods, forKey: moodsKey) }
    private func saveDiaries() { saveDict(diaries, forKey: diaryKey) }
    private func saveImages() { saveDict(imagesBase64, forKey: imageKey) }

    // MARK: - Helpers

    private func key(for date: Date) -> String {
        let f = DateFormatter()
        f.dateFormat = "yyyy-MM-dd"
        return f.string(from: date)
    }

    private func loadDict<T: Decodable>(forKey key: String) -> T? {
        guard let data = UserDefaults.standard.data(forKey: key) else { return nil }
        return try? JSONDecoder().decode(T.self, from: data)
    }

    private func saveDict<T: Encodable>(_ value: T, forKey key: String) {
        if let data = try? JSONEncoder().encode(value) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
}

extension MoodStore {
    func moodsInMonth(_ monthDate: Date) -> [Mood] {
        var cal = Calendar.current
        cal.firstWeekday = 1

        guard
            let start = cal.date(from: cal.dateComponents([.year, .month], from: monthDate)),
            let range = cal.range(of: .day, in: .month, for: monthDate)
        else { return [] }

        return range.compactMap { day -> Mood? in
            guard let d = cal.date(byAdding: .day, value: day - 1, to: start) else { return nil }
            let m = mood(for: d)
            return (m == .none) ? nil : m
        }
    }
}
