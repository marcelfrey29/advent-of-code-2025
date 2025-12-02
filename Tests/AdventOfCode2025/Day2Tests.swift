import Testing
import advent_of_code_2025

struct Day2Test {
    @Test("Test Day 2")
    func day2() {
        let app = Day2()
        #expect(
            app.run(idRanges: [
                "11-22", "95-115", "998-1012", "1188511880-1188511890", "222220-222224",
                "1698522-1698528", "446443-446449", "38593856-38593862", "565653-565659",
                "824824821-824824827", "2121212118-2121212124",
            ]) == 1_227_775_554)
    }

    @Test("Test Invalid ID detection logic") func rotationLogic() {
        let app = Day2()
        #expect(app.checkRange(start: 0, end: 10) == [])
        #expect(app.checkRange(start: 0, end: 0) == [])
        #expect(app.checkRange(start: 10, end: 10) == [])
        #expect(app.checkRange(start: 11, end: 11) == [11])

        #expect(app.checkRange(start: 11, end: 22) == [11, 22])
        #expect(app.checkRange(start: 95, end: 115) == [99])
        #expect(app.checkRange(start: 998, end: 1012) == [1010])
        #expect(app.checkRange(start: 1_188_511_880, end: 1_188_511_890) == [1_188_511_885])
        #expect(app.checkRange(start: 1_698_522, end: 1_698_528) == [])
        #expect(app.checkRange(start: 446443, end: 446449) == [446446])
        #expect(app.checkRange(start: 38_593_856, end: 38_593_862) == [38_593_859])
    }
}
