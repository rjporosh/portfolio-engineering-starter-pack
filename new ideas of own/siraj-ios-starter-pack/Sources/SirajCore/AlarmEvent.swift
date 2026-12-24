import Foundation

public enum AlarmKind: String, Codable, Sendable {
    case sehri, iftar, fajr, dhuhr, asr, maghrib, isha
}

public struct AlarmEvent: Codable, Equatable, Sendable {
    public let id: String
    public let kind: AlarmKind
    public let fireDate: Date
    public let soundAssetID: String?
    public let enabled: Bool

    public init(id: String, kind: AlarmKind, fireDate: Date,
                soundAssetID: String?, enabled: Bool) {
        self.id = id
        self.kind = kind
        self.fireDate = fireDate
        self.soundAssetID = soundAssetID
        self.enabled = enabled
    }
}
