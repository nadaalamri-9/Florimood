import Foundation

enum Mood: String, CaseIterable, Codable, Identifiable {
    case joy = "Joy"
    case sadness = "Sadness"
    case anger = "Anger"
    case fear = "Fear"
    case none

    var id: String { rawValue }

    var imageName: String? {
        switch self {
        case .joy: return "Joy"
        case .sadness: return "Sadness"
        case .anger: return "Anger"
        case .fear: return "Fear"
        case .none: return nil
        }
    }

    var title: String {
        rawValue
    }
}
