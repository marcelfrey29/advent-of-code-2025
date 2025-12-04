import Testing
import advent_of_code_2025

struct Day4Test {
    @Test("Test Day 4")
    func day2() {
        let app = Day4()
        #expect(
            app.run(lines: [
                "..@@.@@@@.",
                "@@@.@.@.@@",
                "@@@@@.@.@@",
                "@.@@@@..@.",
                "@@.@@@@.@@",
                ".@@@@@@@.@",
                ".@.@.@.@@@",
                "@.@@@.@@@@",
                ".@@@@@@@@.",
                "@.@.@@@.@.",
            ]) == 13)
    }

    @Test("Make sure accessible Rolls are counted correctly")
    func accessibleRollsTest() {
        let app = Day4()
        #expect(
            app.checkAccess(field: [
                [".", ".", "."],
                [".", "@", "."],
                [".", ".", "."],
            ]) == 1)
        #expect(
            app.checkAccess(field: [
                ["@", "@", "@"],
                [".", "@", "."],
                [".", ".", "."],
            ]) == 4)  // All elements
        #expect(
            app.checkAccess(field: [
                ["@", "@", "."],
                ["@", "@", "."],
                [".", ".", "."],
            ]) == 4)  // All elements
        #expect(
            app.checkAccess(field: [
                [".", "@", "@"],
                [".", "@", "@"],
                [".", ".", "."],
            ]) == 4)  // All elements
        #expect(
            app.checkAccess(field: [
                ["@", "@", "@"],
                ["@", "@", "@"],
                ["@", "@", "@"],
            ]) == 4)  // Every corner element
    }
}
