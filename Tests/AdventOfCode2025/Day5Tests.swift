import Testing
import advent_of_code_2025

struct Day5Test {
    @Test("Test Day 5")
    func testApp() {
        let app = Day5()
        #expect(
            app.run(instructions: [
                "3-5",
                "10-14",
                "16-20",
                "12-18",
                "",
                "1",
                "5",
                "8",
                "11",
                "17",
                "32",
            ]) == 3)
    }

    @Test("Test fresh product identification logic")
    func day2() {
        let app = Day5()
        app.reset()
        app.processFreshIngredientRanges(range: "1-1")
        #expect(app.isProductFresh(id: 0) == false)
        #expect(app.isProductFresh(id: 1) == true)
        #expect(app.isProductFresh(id: 2) == false)

        app.reset()
        app.processFreshIngredientRanges(range: "1-5")
        #expect(app.isProductFresh(id: 0) == false)
        #expect(app.isProductFresh(id: 1) == true)
        #expect(app.isProductFresh(id: 2) == true)
        #expect(app.isProductFresh(id: 3) == true)
        #expect(app.isProductFresh(id: 4) == true)
        #expect(app.isProductFresh(id: 5) == true)
        #expect(app.isProductFresh(id: 6) == false)
    }
}
