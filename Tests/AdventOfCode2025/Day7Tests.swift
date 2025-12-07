import Testing
import advent_of_code_2025

@Suite("Day 7")
struct Day7Test {
    @Test("Test Day 7")
    func appTest() {
        let app = Day7()
        #expect(
            app.run(instructions: [
                ".......S.......",
                "...............",
                ".......^.......",
                "...............",
            ]
            ) == 1)

        #expect(
            app.run(instructions: [
                ".......S.......",
                "...............",
                ".......^.......",
                "...............",
                "......^.^......",
                "...............",
                ".....^.^.^.....",
                "...............",
                "....^.^...^....",
                "...............",
                "...^.^...^.^...",
                "...............",
                "..^...^.....^..",
                "...............",
                ".^.^.^.^.^...^.",
                "...............",
            ]
            ) == 21)
    }

    @Test("Test Input Transformation")
    func testInputTransformation() {
        let app = Day7()
        #expect(
            app.transformInput(input: [
                ".S."
            ]) == [
                [".", "S", "."]
            ])

        #expect(
            app.transformInput(input: [
                ".S.",
                ".^.",
                "...",
            ]) == [
                [".", "S", "."],
                [".", "^", "."],
                [".", ".", "."],
            ])
    }

    @Test("Make sure the first line is processed correctly.")
    func testFirstLine() {
        let app = Day7()
        #expect(
            app.processFirstLine(
                line: [".", "S", "."],
                nextLine: [".", ".", "."]
            ) == [".", "|", "."])

        #expect(
            app.processFirstLine(
                line: [".", ".", "."],
                nextLine: [".", ".", "."]
            ) == [".", ".", "."])
    }

    @Test("Make sure lines are processed correctly.")
    func testLine() {
        let app = Day7()
        #expect(
            app.processLine(
                line: [".", "|", "."],
                nextLine: [".", ".", "."]
            ) == ([".", "|", "."], 0))  // No split: Continue

        #expect(
            app.processLine(
                line: [".", "|", "."],
                nextLine: ["^", ".", "."]
            ) == (["^", "|", "."], 0))  // We don't hit the split => Continue

        #expect(
            app.processLine(
                line: [".", "|", "."],
                nextLine: ["^", ".", "^"]
            ) == (["^", "|", "^"], 0))  // We don't hit the split => Continue

        #expect(
            app.processLine(
                line: [".", "|", "."],
                nextLine: [".", "^", "."]
            ) == (["|", "^", "|"], 1))  // Split => Splitter remains and beams are added on the left and right
    }
}
