import Testing
import advent_of_code_2025

@Suite("Day 9")
struct Day9Test {
    @Test("Test Day 9")
    func appTest() {
        let app = Day9()
        #expect(
            app.run(instructions: [
                "7,1",
                "11,1",
                "11,7",
                "9,7",
                "9,5",
                "2,5",
                "2,3",
                "7,3",
            ]
            ) == 50)
    }

    @Test("Test Input Transformation")
    func testInputTransformation() {
        let app = Day9()
        #expect(
            app.transformInput(input: [
                "1,2"
            ]) == [
                Tile(x: 1, y: 2)
            ])
        #expect(
            app.transformInput(input: [
                "1,2",
                "9,8",
            ]) == [
                Tile(x: 1, y: 2),
                Tile(x: 9, y: 8),
            ])
    }

    @Test("Test area calculation.")
    func areaCalc() {
        #expect((Tile(x: 2, y: 5).getArea(otherCorner: Tile(x: 9, y: 7))) == 24)
        #expect((Tile(x: 7, y: 1).getArea(otherCorner: Tile(x: 11, y: 7))) == 35)
        #expect((Tile(x: 7, y: 3).getArea(otherCorner: Tile(x: 2, y: 3))) == 6)
        #expect((Tile(x: 2, y: 5).getArea(otherCorner: Tile(x: 11, y: 1))) == 50)
    }
}
