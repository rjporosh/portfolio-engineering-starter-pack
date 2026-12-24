import Foundation

public struct DiagnosticReport: Codable, Sendable {
    public let reportID: UUID
    public let appVersion: String
    public let osVersion: String
    public let deviceModel: String
    public let localeIdentifier: String
    public let timeZoneIdentifier: String
    public let category: String
    public let occurredAt: Date

    public init(reportID: UUID = UUID(), appVersion: String, osVersion: String,
                deviceModel: String, localeIdentifier: String, timeZoneIdentifier: String,
                category: String, occurredAt: Date = .now) {
        self.reportID = reportID
        self.appVersion = appVersion
        self.osVersion = osVersion
        self.deviceModel = deviceModel
        self.localeIdentifier = localeIdentifier
        self.timeZoneIdentifier = timeZoneIdentifier
        self.category = category
        self.occurredAt = occurredAt
    }
}
