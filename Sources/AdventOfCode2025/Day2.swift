public class Day2 {
    public init() {}

    public func run(
        idRanges: [String]
    ) -> Int {
        var invalidIds: [Int] = []

        for idRange in idRanges {
            let idElements = idRange.split(separator: "-").map(String.init).map(Int.init) as! [Int]
            invalidIds.append(contentsOf: checkRange(start: idElements[0], end: idElements[1]))
        }

        return invalidIds.reduce(0, { partialResult, value in partialResult + value })
    }

    public func checkRange(start: Int, end: Int) -> [Int] {
        var invalidIds: [Int] = []
        for i in start...end {
            let iString = String(i)

            // Odd numbers can't have a repeating pattern: skip
            let characterCount = iString.count
            if characterCount % 2 != 0 {
                continue
            }

            // Split even string in the middle and compare both parts.
            // If both parts are the same, the ID is not valid.
            let left = iString.prefix(characterCount / 2).map(String.init).joined()
            let right = iString.suffix(characterCount / 2).map(String.init).joined()
            if left == right {
                invalidIds.append(i)
            }
        }
        return invalidIds
    }
}
