import Testing
import advent_of_code_2025

@Suite("Day 6")
struct Day6Test {
    @Test("Test Day 6")
    func day2() {
        let app = Day6()
        #expect(
            app.run(instructions: [
                "1 1",
                "1 1",
                "* *",
            ]
            ) == 2)  // (1*1) + (1*1)
        #expect(
            app.run(instructions: [
                "1 1",
                "2 3",
                "* *",
            ]
            ) == 5)  // (1*2) + (1*3)
        #expect(
            app.run(instructions: [
                "1 1",
                "1 1",
                "+ +",
            ]
            ) == 4)  // (1+1) + (1+1)
        #expect(
            app.run(instructions: [
                "1 1",
                "2 3",
                "+ +",
            ]
            ) == 7)  // (1+2) + (1+3)

        #expect(
            app.run(instructions: [
                "1 2 3",
                "1 2 3",
                "* + *",
            ]
            ) == 14)

        #expect(
            app.run(instructions: [
                "10 11 10",
                "10 11 10",
                "* + *",
            ]
            ) == 222)

        #expect(
            app.run(instructions: [
                "123 328   51  64",
                " 45  64  387  23",
                "  6  98  215 314",
                "*   +    *   +",
            ]
            ) == 4_277_556)
    }

    @Test("Make sure the input is transformed correctly (e.g. multiple spaces removed)")
    func accessibleRollsTest() {
        let app = Day6()
        #expect(
            app.transformInput(input: [
                "1 2 3",
                "1 2 3",
                "* + *",
            ]
            ) == [
                ["1", "2", "3"],
                ["1", "2", "3"],
                ["*", "+", "*"],
            ])

        #expect(
            app.transformInput(input: [
                " 1 2 3",
                "1 2 3 ",
                " * + * ",
            ]
            ) == [
                ["1", "2", "3"],
                ["1", "2", "3"],
                ["*", "+", "*"],
            ])

        #expect(
            app.transformInput(input: [
                "1    2   3",
                "1  2             3",
                "*     +                   *",
            ]
            ) == [
                ["1", "2", "3"],
                ["1", "2", "3"],
                ["*", "+", "*"],
            ])
    }
}
