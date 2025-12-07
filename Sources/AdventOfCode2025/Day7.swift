public class Day7 {
    public init() {}

    public func run(
        instructions: [String]
    ) -> Int {
        var splitCount = 0

        // Transform input to allow column-based operations
        let input = transformInput(input: instructions)

        // Handle first line
        var nextLine = processFirstLine(line: input[0], nextLine: input[1])

        // Process all lines: Because the first line was already processed, we need to start processing the
        // lines from index 1. Because the last line doesn't include any splits (and we access lineIndex+1),
        // we have to ignore the last line too.
        for lineIndex in 1...input.count - 2 {
            let result = processLine(line: nextLine, nextLine: input[lineIndex + 1])
            nextLine = result.0
            splitCount += result.1
        }

        return splitCount
    }

    public func processFirstLine(line: [String], nextLine: [String]) -> [String] {
        var newNextLine: [String] = nextLine

        for position in 0...line.count - 1 {
            let currentElement = line[position]

            if currentElement == "S" {
                newNextLine[position] = "|"
            }
        }
        return newNextLine
    }

    public func processLine(line: [String], nextLine: [String]) -> ([String], Int) {
        var newNextLine: [String] = nextLine
        var splitCount = 0

        for position in 0...line.count - 1 {
            let currentElement = line[position]
            let nextElement = nextLine[position]

            if currentElement == "|" {
                // The element in the next line is a splitter, so we need to split the beam
                // by adding one on each side of the current position.
                if nextElement == "^" {
                    splitCount += 1
                    newNextLine[position - 1] = "|"
                    newNextLine[position + 1] = "|"
                }
                // Otherwise the beam continues to flow downwards
                else {
                    newNextLine[position] = "|"
                }
            }
        }
        return (newNextLine, splitCount)
    }

    /// Transform the input so that we can perform column-based operations.
    ///
    /// - Parameter input: The line of instructions
    /// - Returns: an 2D field where each column is a task
    public func transformInput(input: [String]) -> [[String]] {
        var transformedInput: [[String]] = []

        for line in input {
            let parts = Array(line).map(String.init)
            transformedInput.append(parts)
        }

        return transformedInput
    }
}
