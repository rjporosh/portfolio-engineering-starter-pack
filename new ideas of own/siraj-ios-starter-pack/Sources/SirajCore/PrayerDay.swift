import Foundation

public struct PrayerDay: Codable, Equatable, Sendable {
    public let localDate: String
    public let timeZoneIdentifier: String
    public let fajr: String
    public let sunrise: String
    public let dhuhr: String
    public let asr: String
    public let maghrib: String
    public let isha: String
    public let source: String
    public let calculationMethod: String
    public let confirmedByUser: Bool

    public init(localDate: String, timeZoneIdentifier: String, fajr: String,
                sunrise: String, dhuhr: String, asr: String, maghrib: String,
                isha: String, source: String, calculationMethod: String,
                confirmedByUser: Bool) {
        self.localDate = localDate
        self.timeZoneIdentifier = timeZoneIdentifier
        self.fajr = fajr
        self.sunrise = sunrise
        self.dhuhr = dhuhr
        self.asr = asr
        self.maghrib = maghrib
        self.isha = isha
        self.source = source
        self.calculationMethod = calculationMethod
        self.confirmedByUser = confirmedByUser
    }
}
