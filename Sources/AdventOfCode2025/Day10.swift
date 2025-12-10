import Foundation

public class Day10 {
    public init() {}

    public func run(
        instructions: [String]
    ) -> Int {
        var machines: [Machine] = []
        for line in instructions {
            machines.append(Machine.init(definition: line))
        }

        var totalPresses = 0
        for machine in machines {
            let presses = machine.getPressesToTarget()
            totalPresses += presses
        }

        return totalPresses
    }
}

public class Machine {
    public var initialState: [Bool] = []
    public var status: [Bool] = []
    public var targetStatus: [Bool] = []
    public var buttons: [[Int]] = []

    public init(definition: String) {
        (initialState, status, targetStatus, buttons) = self.setupMachine(definition: definition)
    }

    public func setupMachine(definition: String) -> (
        initialStatus: [Bool], status: [Bool], targetStatus: [Bool], buttons: [[Int]]
    ) {
        var initialStatus: [Bool] = []
        var targetStatus: [Bool] = []

        var buttons: [[Int]] = []
        let parts = definition.components(separatedBy: " ")
        for part in parts {
            if part.starts(with: "[") {
                var data = part
                data = data.replacingOccurrences(of: "[", with: "")
                data = data.replacingOccurrences(of: "]", with: "")

                for light in Array(data).map(String.init) {
                    if light == "#" {
                        targetStatus.append(true)
                    } else {
                        targetStatus.append(false)
                    }
                    initialStatus.append(false)
                }

            } else if part.starts(with: "(") {
                var data = part
                data = data.replacingOccurrences(of: "(", with: "")
                data = data.replacingOccurrences(of: ")", with: "")

                var button: [Int] = []
                for control in data.components(separatedBy: ",") {
                    button.append(Int(control)!)
                }
                buttons.append(button)
            } else if part.starts(with: "{") {
                // Joltages are ignored
            } else {
                fatalError("Invalid machine component")
            }
        }

        return (initialStatus, status: initialStatus, targetStatus, buttons)
    }

    public func getPressesToTarget() -> Int {
        if self.targetStatus == self.status {
            return 0
        }

        var countToGoal = Int.max
        for combination in generateCombinations(buttons: self.buttons) {

            self.reset()

            var c = 0
            for button in combination {
                self.toggle(button: button)
                c += 1
                if self.status == self.targetStatus {
                    if c < countToGoal {
                        countToGoal = c
                    }
                }
            }
        }

        return countToGoal
    }

    // AI-Completed Function
    // Generate all possible combinations (power set)
    private func generateCombinations(buttons: [[Int]]) -> [[[Int]]] {
        var result: [[[Int]]] = [[]]

        for button in buttons {
            let currentCount = result.count
            for i in 0..<currentCount {
                var newCombination = result[i]
                newCombination.append(button)
                result.append(newCombination)
            }
        }

        return result
    }

    public func toggle(button: [Int]) {
        for position in button {
            self.status[position] = !self.status[position]
        }
    }

    public func reset() {
        self.status = self.initialState
    }
}
