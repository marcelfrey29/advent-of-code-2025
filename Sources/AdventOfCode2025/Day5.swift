public class Day5 {
    public init() {}

    var freshIngredientIds: [[Int]] = []

    public func run(
        instructions: [String]
    ) -> Int {
        var freshProductCount = 0

        var continueWithIngredientIds = false
        for line in instructions {
            // Empty line switches from adding fresh product IDs to checking if a product with the
            // given ID is fresh. The empty line needs to be skipped.
            if line == "" {
                continueWithIngredientIds = true
            } else if continueWithIngredientIds == false {
                self.processFreshIngredientRanges(range: line)
            } else {
                let isFresh = self.isProductFresh(id: Int(line)!)
                if isFresh {
                    freshProductCount += 1
                }
            }
        }

        return freshProductCount
    }

    public func processFreshIngredientRanges(range: String) {
        let parts = range.split(separator: "-").map(String.init)
        let fromTo = [Int(parts[0])!, Int(parts[1])!]
        self.freshIngredientIds.append(fromTo)
    }

    public func isProductFresh(id: Int) -> Bool {
        for freshProductRange in self.freshIngredientIds {
            if id >= freshProductRange[0] && id <= freshProductRange[1] {
                return true
            }
        }
        return false
    }

    public func reset() {
        self.freshIngredientIds = []
    }
}
