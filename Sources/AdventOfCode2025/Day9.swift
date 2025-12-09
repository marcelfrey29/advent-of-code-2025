import Foundation

public class Day9 {
    public init() {}

    public func run(
        instructions: [String]
    ) -> Int {
        var largestArea = 0
        let tiles = transformInput(input: instructions)

        // TODO: Improve performance: Currently we process all distances twice, e.g. a->b and b->a
        for firstCorner in tiles {
            for secondCorner in tiles {
                // Skip are to self
                if firstCorner.id == secondCorner.id {
                    continue
                }

                let area = firstCorner.getArea(otherCorner: secondCorner)
                if area > largestArea {
                    largestArea = area
                }
            }
        }

        return largestArea
    }

    /// Transform the input so we have a list of tiles in the 2D space.
    ///
    /// - Parameter input: The line of instructions
    /// - Returns: a list of Tiles
    public func transformInput(input: [String]) -> [Tile] {
        var transformedInput: [Tile] = []

        for line in input {
            let parts = line.components(separatedBy: ",")
            transformedInput.append(
                Tile(x: Int(parts[0])!, y: Int(parts[1])!))
        }

        return transformedInput
    }
}

public class Tile: Equatable {

    public static func == (lhs: Tile, rhs: Tile) -> Bool {
        lhs.x == rhs.x && lhs.y == rhs.y
    }

    let id = UUID.init()
    let x: Int
    let y: Int

    public init(x: Int, y: Int) {
        self.x = x
        self.y = y
    }

    public func getArea(otherCorner: Tile) -> Int {
        return (abs(self.x - otherCorner.x) + 1) * (abs(self.y - otherCorner.y) + 1)
    }
}
