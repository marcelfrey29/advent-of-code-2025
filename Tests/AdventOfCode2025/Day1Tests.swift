import Testing
import advent_of_code_2025

struct Day1Test {

    @Test("Test Rotation Logic") func rotationLogic() {
        let day1 = Day1()
        #expect(day1.rotate(position: 50, right: true, rotation: 1) == 51)
        #expect(day1.rotate(position: 50, right: false, rotation: 1) == 49)

        #expect(day1.rotate(position: 0, right: true, rotation: 1) == 1)
        #expect(day1.rotate(position: 0, right: false, rotation: 1) == 99)
        #expect(day1.rotate(position: 99, right: true, rotation: 1) == 0)
        #expect(day1.rotate(position: 99, right: false, rotation: 1) == 98)

        #expect(day1.rotate(position: 0, right: true, rotation: 150) == 50)
        #expect(day1.rotate(position: 50, right: false, rotation: 150) == 0)

        #expect(day1.rotate(position: 50, right: false, rotation: 300) == 50)

        #expect(day1.rotate(position: 5, right: false, rotation: 10) == 95)
        #expect(day1.rotate(position: 95, right: true, rotation: 5) == 0)
    }

    @Test("Test Day 1 Example") func day1() {
        let day1 = Day1()
        #expect(day1.run(instructions: ["L50"]) == 1)
        #expect(day1.run(instructions: ["R50"]) == 1)

        #expect(day1.run(instructions: ["L1"]) == 0)

        #expect(
            day1.run(instructions: [
                "L68",
                "L30",
                "R48",
                "L5",
                "R60",
                "L55",
                "L1",
                "L99",
                "R14",
                "L82",
            ]) == 3)
    }
}
