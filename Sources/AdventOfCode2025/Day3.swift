public class Day3 {
    public init() {}

    public func run(
        batteryBanks: [String]
    ) -> Int {
        var joltages: [Int] = []

        for bank in batteryBanks {
            joltages.append(findHighestJoltage(bank: bank))
        }

        return joltages.reduce(0, { partialResult, value in partialResult + value })
    }

    public func findHighestJoltage(bank: String) -> Int {
        let batteries = Array(bank).map(String.init).map(Int.init) as! [Int]

        var first = -1
        var second = -1

        // We iterate from zero to length - 2 because a regular iteration goes from 0 to length - 1 but
        // we always look at i and i+1, so we must stop one step earlier to prevent an index out of
        // bounds error
        for i in 0...batteries.count - 2 {
            let majorJoltage = batteries[i]
            if majorJoltage > first {
                first = majorJoltage
                second = -1  // Reset minor value once there is a new major
            }
            let minorJoltage = batteries[i + 1]
            if minorJoltage > second {
                second = minorJoltage
            }
        }
        return Int("\(first)\(second)")!
    }
}
