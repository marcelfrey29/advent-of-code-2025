import ArgumentParser

@main
struct advent_of_code_2025: ParsableCommand {
    @Option(help: "The day of Advent of Code to run.")
    public var day: String

    public func run() {
        print("Running Advent of Code Day " + self.day)

        switch Int(self.day) {
        case 1:
            let instructions = readfileAndGetLines(file: "Day1.txt")
            let solution = Day1().run(instructions: instructions)
            print("Result for Day 1: " + String(solution))
            return
        case 2:
            let instructions = readfileAndGetLines(file: "Day2.txt")[0].split(separator: ",").map(
                String.init)
            let solution = Day2().run(idRanges: instructions)
            print("Result for Day 2: " + String(solution))
        case 3:
            let instructions = readfileAndGetLines(file: "Day3.txt")
            let solution = Day3().run(batteryBanks: instructions)
            print("Result for Day 3: " + String(solution))
            return
        case 4:
            let instructions = readfileAndGetLines(file: "Day4.txt")
            let solution = Day4().run(lines: instructions)
            print("Result for Day 4: " + String(solution))
            return
        case 5:
            let instructions = readfileAndGetLines(file: "Day5.txt")
            let solution = Day5().run(instructions: instructions)
            print("Result for Day 5: " + String(solution))
            return
        case 6:
            let instructions = readfileAndGetLines(file: "Day6.txt")
            let solution = Day6().run(instructions: instructions)
            print("Result for Day 6: " + String(solution))
            return
        case 7:
            let instructions = readfileAndGetLines(file: "Day7.txt")
            let solution = Day7().run(instructions: instructions)
            print("Result for Day 7: " + String(solution))
            return
        case 9:
            let instructions = readfileAndGetLines(file: "Day9.txt")
            let solution = Day9().run(instructions: instructions)
            print("Result for Day 9: " + String(solution))
            return
        case 10:
            let instructions = readfileAndGetLines(file: "Day10.txt")
            let solution = Day10().run(instructions: instructions)
            print("Result for Day 10: " + String(solution))
            return
        case 11:
            let instructions = readfileAndGetLines(file: "Day11.txt")
            let solution = Day11().run(instructions: instructions)
            print("Result for Day 11: " + String(solution))
            return
        default:
            print("No solution for Day " + day)
        }
    }

    func readfileAndGetLines(file: String) -> [String] {
        let contents = try! String(contentsOfFile: file, encoding: .utf8)
        let parts = contents.components(separatedBy: "\n")
        return parts
    }
}
