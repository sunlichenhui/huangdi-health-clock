import XCTest
@testable import HuangdiHealthClockCore

final class HealthClockTests: XCTestCase {
    func testMapsLateNightToZiHour() {
        XCTAssertEqual(periodID(hour: 23), "zi")
        XCTAssertEqual(periodID(hour: 0), "zi")
    }

    func testMapsDaytimeTwoHourWindows() {
        XCTAssertEqual(periodID(hour: 1), "chou")
        XCTAssertEqual(periodID(hour: 6), "mao")
        XCTAssertEqual(periodID(hour: 12), "wu")
        XCTAssertEqual(periodID(hour: 22), "hai")
    }

    func testAllPeriodsHaveShortReminderContent() {
        for period in HealthClock.periods {
            XCTAssertFalse(period.name.isEmpty)
            XCTAssertFalse(period.modernTimeRange.isEmpty)
            XCTAssertFalse(period.meridian.isEmpty)
            XCTAssertEqual(period.recommended.count, 3)
            XCTAssertEqual(period.avoided.count, 3)
            XCTAssertLessThanOrEqual(period.reminder.count, 28)
        }
    }

    private func periodID(hour: Int) -> String {
        var components = DateComponents()
        components.calendar = Calendar(identifier: .gregorian)
        components.year = 2026
        components.month = 6
        components.day = 14
        components.hour = hour

        let date = components.date!
        let calendar = Calendar(identifier: .gregorian)
        return HealthClock.period(for: date, calendar: calendar).id
    }
}
