public class Day1 {
    public init() {}

    public func run(
        instructions: [String]
    ) -> Int {
        var zeroCounter = 0
        var position = 50  // Dial starts at 50

        for instruction in instructions {
            let right = instruction.starts(with: "R")
            let rotation = Int(instruction.dropFirst())!
            let result = rotate(position: position, right: right, rotation: rotation)
            if result == 0 {
                zeroCounter += 1
            }
            position = result
        }

        return zeroCounter
    }

    public func rotate(position: Int, right: Bool, rotation: Int) -> Int {
        // This was my inital problem: I didn't properly handle inputs >100.
        var rotation = rotation
        while rotation > 100 {
            rotation -= 100
        }

        let result: Int
        if right {
            result = position + rotation
            if result > 99 {
                return result - (99 + 1)
            }
            return result
        } else {
            result = position - rotation
            if result < 0 {
                return (99 + 1) - (result * -1)
            }
            return result
        }
    }
}
