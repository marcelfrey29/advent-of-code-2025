import Testing
import advent_of_code_2025

@Suite("Day 10")
struct Day10Test {
    @Test("Test Day 10")
    func appTest() {
        let app = Day10()
        #expect(
            app.run(instructions: [
                "[.##.] (3) (1,3) (2) (2,3) (0,2) (0,1) {3,5,4,7}",
                "[...#.] (0,2,3,4) (2,3) (0,4) (0,1,2) (1,2,3,4) {7,5,12,7,2}",
                "[.###.#] (0,1,2,3,4) (0,3,4) (0,1,2,4,5) (1,2) {10,11,11,5,10,5}",
            ]
            ) == 7)
    }

    @Test("Test Machine Setup")
    func testInputTransformation() {
        var machine = Machine(definition: "[.##.] (0,2,3) {3,5,4,7}")
        #expect(machine.status == [false, false, false, false])
        #expect(machine.targetStatus == [false, true, true, false])
        #expect(
            machine.buttons == [
                [0, 2, 3]
            ])

        machine = Machine(definition: "[.##.] (0,2,3) (1) (1,3) {3,5,4,7}")
        #expect(machine.status == [false, false, false, false])
        #expect(machine.targetStatus == [false, true, true, false])
        #expect(
            machine.buttons == [
                [0, 2, 3],
                [1],
                [1, 3],
            ])
    }

    @Test("Test Toggle and Reset")
    func testControls() {
        let machine = Machine(definition: "[....] (0,2,3) {3,5,4,7}")
        #expect(machine.status == [false, false, false, false])
        machine.toggle(button: [1])
        #expect(machine.status == [false, true, false, false])
        machine.toggle(button: [1])
        #expect(machine.status == [false, false, false, false])
        machine.toggle(button: [1, 2])
        #expect(machine.status == [false, true, true, false])
        machine.toggle(button: [0, 1, 2, 3])
        #expect(machine.status == [true, false, false, true])
        machine.reset()
        #expect(machine.status == [false, false, false, false])
    }

    @Test("Make sure the least number of button presses are returned")
    func testPressCount() {
        var machine = Machine(definition: "[....] (0,2,3) {3,5,4,7}")
        #expect(machine.getPressesToTarget() == 0)  // Initial State is target, zero clicks

        machine = Machine(definition: "[.##.] (3) (1,3) (2) (2,3) (0,2) (0,1) {3,5,4,7}")
        #expect(machine.getPressesToTarget() == 2)

        machine = Machine(
            definition: "[...#.] (0,2,3,4) (2,3) (0,4) (0,1,2) (1,2,3,4) {7,5,12,7,2}")
        #expect(machine.getPressesToTarget() == 3)

        machine = Machine(
            definition: "[.###.#] (0,1,2,3,4) (0,3,4) (0,1,2,4,5) (1,2) {10,11,11,5,10,5}")
        #expect(machine.getPressesToTarget() == 2)
    }
}
