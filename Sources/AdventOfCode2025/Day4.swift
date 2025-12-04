public class Day4 {
    public init() {}

    public func run(
        lines: [String]
    ) -> Int {
        var positions: [[String]] = []

        // Create field
        for line in lines {
            let row = Array(line).map(String.init)
            positions.append(row)
        }

        return checkAccess(field: positions)
    }

    public func checkAccess(field: [[String]]) -> Int {
        var accessibleRolls = 0

        // We check row by row, so we iterate over each.
        for fieldRow in 0...(field.count - 1) {

            // Each row has multiple positions, so we iterate over them one by one.
            for fieldCol in 0...(field[fieldRow].count - 1) {
                // Skip all fields that don't have a roll of paper.
                // Further checks are only performed for positions that have a roll on it.
                if field[fieldRow][fieldCol] != "@" {
                    continue
                }

                var adjacentRollCount = 0

                // We need to iterate over the 8 sourrounding position.
                // It's important that we skip the current position here because the current coll doesn't count.
                //
                // Iterate the lines -1...+1 (top to bottom)
                adjacentCheckLoop: for checkRowIndex in -1...1 {

                    // And the positions -1...+1 (left to right)
                    for checkColIndex in -1...1 {

                        // Check the current position which is located at 0|0.
                        if checkRowIndex == 0 && checkColIndex == 0 {
                            continue
                        }

                        let checkRowPosition = fieldRow + checkRowIndex
                        let checkColPosition = fieldCol + checkColIndex

                        // I assume the field can be accessed from all four sides. This means we skip all out of bounds indices.
                        //
                        // An alternative would be that we have a "globe"-like field meaning that we end on the right side of the field
                        // if we move one step left if we're on the left side.
                        // In this case we would jump to the other end of the field.
                        if checkRowPosition < 0
                            || checkRowPosition >= field.count
                            || checkColPosition < 0
                            || checkColPosition >= field[fieldRow].count
                        {
                            continue
                        }

                        // If the sourrounding field contains a roll, we increase our counter
                        if field[checkRowPosition][checkColPosition] == "@" {
                            adjacentRollCount += 1
                        }

                        // Performance Optimization:
                        // Once we've seen 4 rolls, further counting is not necessary so we can quit early and jump
                        // to the check directly.
                        //
                        // The performance was compares using `time`, e.g.
                        // `time swift run advent-of-code-2025 --day 4`
                        //
                        // Without Optimization:
                        // `swift run advent-of-code-2025 --day 4  0.19s user 0.05s system 40% cpu 0.577 total`
                        //
                        // With Optimization:
                        // `swift run advent-of-code-2025 --day 4  0.17s user 0.05s system 39% cpu 0.564 total`
                        //
                        // Result: Faster execution time and reduced resource consumption 🚀
                        if accessibleRolls >= 4 {
                            continue adjacentCheckLoop
                        }
                    }
                }

                // An roll is accessible once there are less than four rolls
                if adjacentRollCount < 4 {
                    accessibleRolls += 1
                }
            }
        }
        return accessibleRolls
    }
}
