import Testing
import advent_of_code_2025

@Suite("Day 11")
struct Day11Test {
    @Test("Test Day 11")
    func appTest() {
        let app = Day11()
        #expect(
            app.run(instructions: [
                "aaa: you hhh",
                "you: bbb ccc",
                "bbb: ddd eee",
                "ccc: ddd eee fff",
                "ddd: ggg",
                "eee: out",
                "fff: out",
                "ggg: out",
                "hhh: ccc fff iii",
                "iii: out",
            ]
            ) == 5)
    }
}
