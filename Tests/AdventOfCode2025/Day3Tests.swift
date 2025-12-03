import Testing
import advent_of_code_2025

struct Day3Test {
    @Test("Test Day 3")
    func day2() {
        let app = Day3()
        #expect(
            app.run(batteryBanks: [
                "987654321111111",
                "811111111111119",
                "234234234234278",
                "818181911112111",
            ]) == 357)
    }

    @Test("Make sure the highest joltage is enabled for each pack")
    func rotationLogic() {
        let app = Day3()
        #expect(app.findHighestJoltage(bank: "10") == 10)
        #expect(app.findHighestJoltage(bank: "101") == 11)
        #expect(app.findHighestJoltage(bank: "123") == 23)
        #expect(app.findHighestJoltage(bank: "12323") == 33)
        #expect(app.findHighestJoltage(bank: "1232323") == 33)

        #expect(app.findHighestJoltage(bank: "987654321111111") == 98)
        #expect(app.findHighestJoltage(bank: "811111111111119") == 89)
        #expect(app.findHighestJoltage(bank: "234234234234278") == 78)
        #expect(app.findHighestJoltage(bank: "818181911112111") == 92)
    }
}
