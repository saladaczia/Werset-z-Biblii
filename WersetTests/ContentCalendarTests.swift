import Foundation
import Testing
@testable import Werset_z_Biblii

@MainActor
struct ContentCalendarTests {
    @Test func dailyContentIsContinuousThroughJune2027AndMatchesWidgets() throws {
        let suite = "ContentCalendarTests.\(UUID().uuidString)"
        let store = try #require(UserDefaults(suiteName: suite))
        defer { store.removePersistentDomain(forName: suite) }
        let calendar = Calendar.current
        let end = try #require(calendar.date(from: DateComponents(year: 2027, month: 6, day: 30)))
        let vm = VersesViewModel(favoritesStore: store, backgroundStore: store, now: { end })
        let requiredCount = (calendar.dateComponents([.day], from: vm.firstDate, to: end).day ?? 0) + 1
        #expect(vm.verses.count >= requiredCount)
        let months = ["stycznia", "lutego", "marca", "kwietnia", "maja", "czerwca",
                      "lipca", "sierpnia", "września", "października", "listopada", "grudnia"]
        let widgetVerses = WidgetVerse.load()
        #expect(widgetVerses.count == vm.verses.count)
        for index in 0..<min(requiredCount, vm.verses.count) {
            let date = try #require(calendar.date(byAdding: .day, value: index, to: vm.firstDate))
            let components = calendar.dateComponents([.day, .month], from: date)
            let day = try #require(components.day)
            let month = try #require(components.month)
            let verse = vm.verses[index]
            #expect(verse.date == "\(day) \(months[month - 1])")
            #expect(!verse.message.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            vm.selectDate(date)
            #expect(vm.selectedIndex == index)
            let widget = WidgetVerse.on(date, verses: widgetVerses, calendar: calendar)
            #expect(widget?.verse == verse.verse)
            #expect(widget?.reference == verse.reference)
        }
        let additions = vm.verses.dropFirst(505).prefix(212)
        #expect(additions.count == 212)
        #expect(Set(additions.map(\.message)).count == 212)
        #expect(Set(additions.map(\.favoriteKey)).count == 212)
        let previousMessages = Set(vm.verses.prefix(505).map(\.message))
        #expect(previousMessages.isDisjoint(with: additions.map(\.message)))
    }

    @Test func decemberRemainsUnavailableUntilItsDayArrives() throws {
        let suite = "ContentAvailabilityTests.\(UUID().uuidString)"
        let store = try #require(UserDefaults(suiteName: suite))
        defer { store.removePersistentDomain(forName: suite) }
        let calendar = Calendar.current
        let november30 = try #require(calendar.date(from: DateComponents(year: 2026, month: 11, day: 30)))
        let december1 = try #require(calendar.date(byAdding: .day, value: 1, to: november30))
        let before = VersesViewModel(favoritesStore: store, backgroundStore: store, now: { november30 })
        before.selectDate(december1)
        #expect(before.selectedIndex == 504)
        #expect(before.currentVerse?.date == "30 listopada")
        let after = VersesViewModel(favoritesStore: store, backgroundStore: store, now: { december1 })
        #expect(after.selectedIndex == 505)
        #expect(after.currentVerse?.date == "1 grudnia")
    }
}
