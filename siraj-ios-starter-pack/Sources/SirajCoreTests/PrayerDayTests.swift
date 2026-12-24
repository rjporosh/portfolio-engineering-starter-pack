import XCTest
@testable import SirajCore

final class PrayerDayTests: XCTestCase {
    func testConfirmedFlagIsPreserved() {
        let day = PrayerDay(localDate: "2026-12-23", timeZoneIdentifier: "Asia/Dhaka",
            fajr: "05:10", sunrise: "06:30", dhuhr: "12:00", asr: "15:20",
            maghrib: "17:20", isha: "18:40", source: "test",
            calculationMethod: "test", confirmedByUser: true)
        XCTAssertTrue(day.confirmedByUser)
    }
}
