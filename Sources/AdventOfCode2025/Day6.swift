public class Day6 {
    public init() {}

    var freshIngredientIds: [[Int]] = []

    public func run(
        instructions: [String]
    ) -> Int {
        // Transform input to allow column-based operations
        let input = transformInput(input: instructions)

        var totalResult = 0

        // Iterate over the excercies (columns).
        for excerciseId in 0...input[input.count - 1].count - 1 {
            var result = 0
            let operation = input[input.count - 1][excerciseId]

            // Iterate over all numbers (and the operation) of an exercise (rows)
            for numberIndex in 0...input.count - 1 {
                let value = input[numberIndex][excerciseId]
                if value == operation {
                    continue
                }
                if operation == "+" {
                    result += Int(value)!
                } else {
                    // Prevent multiply with zero
                    if result == 0 {
                        result = 1
                    }
                    result *= Int(value)!
                }
            }

            // Add excercise result to total result
            totalResult += result
        }

        return totalResult
    }

    /// Transform the input so that we can perform column-based operations.
    ///
    /// - Parameter input: The line of instructions
    /// - Returns: an 2D field where each column is a task
    public func transformInput(input: [String]) -> [[String]] {
        var transformedInput: [[String]] = []

        for line in input {
            // Replace multiple spaces with a single one to allow a clean split
            let cleanedString =
                line
                .trimmingCharacters(in: .whitespaces)
                .replacing(try! Regex(" +"), with: " ", maxReplacements: .max)

            // Split
            let parts = cleanedString.components(separatedBy: " ")
            transformedInput.append(parts)
        }

        return transformedInput
    }
}
