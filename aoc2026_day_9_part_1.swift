import Foundation
import UIKit

class ViewController: UIViewController {

    let input =
    """
    """

    let testInput =
    """
    ..........
    .|.F..|...
    ..|....-..
    ...L.F-..J
    L...#...-.
    .....-...|
    ..7#L..|..
    |.........
    ..||..-.-.
    ..........
    """

    override func viewDidLoad() {
        super.viewDidLoad()

        parse()
        part1()
        part2()
    }

    var strings: [String] = []

    var map: [[String]] = []

    var priceDict: [String: Int] = [
        "|": 2, "-": 3, "F": 5, "7": 7, "L": 11, "J": 13
    ]

    func parse() {
        strings = testInput.split(separator: "\n", omittingEmptySubsequences: true)
//        strings = input.split(separator: "\n", omittingEmptySubsequences: true)
            .map { String($0) }

        map = strings.map({ $0.map({ String($0) }) })
    }

    func calculatePrinting(map: [[String]]) -> Int {
        var result = 0
        let height = map.count
        let width = map[0].count
        for i in 0..<height {
            for j in 0..<width {
                let elem = map[i][j]
                result += (priceDict[elem] ?? 0) * (i + 1 + 1000 * j)
            }
        }
        return result
    }

    func isF(map: [[String]], i: Int, j: Int) -> Bool {
        let height = map.count
        let width = map[0].count

        let possibleTops = ["-", "L", "J", "#"]
        let possibleLefts = ["|", "7", "J", "#"]

        let restrictedRights = ["|", "F", "#", "L"]
        let restrictedBottoms = ["-", "F", "#", "7"]

        if (i == 0 || possibleTops.contains(map[i - 1][j])) &&
           (j == 0 || possibleLefts.contains(map[i][j - 1])) &&
           (j < width - 1 && !restrictedRights.contains(map[i][j + 1])) &&
           (i < height - 1 && !restrictedBottoms.contains(map[i + 1][j])) {
            return true
        }

        let possibleRights = ["-", "7", "J"]
        let possibleBottoms = ["|", "L", "J"]

        if j < width - 1 && possibleRights.contains(map[i][j + 1]) &&
            i < height - 1 && possibleBottoms.contains(map[i + 1][j]) {
            return true
        }
        return  false
    }

    func is7(map: [[String]], i: Int, j: Int) -> Bool {
        let height = map.count
        let width = map[0].count

        let possibleTops = ["-", "L", "J", "#"]
        let possibleRights = ["|", "F", "L", "#"]

        let restrictedLefts = ["|", "7", "#", "J"]
        let restrictedBottoms = ["-", "F", "#", "7"]

        if (i == 0 || possibleTops.contains(map[i - 1][j])) &&
           (j == width - 1 || possibleRights.contains(map[i][j + 1])) &&
           (j > 0 && !restrictedLefts.contains(map[i][j - 1])) &&
           (i < height - 1 && !restrictedBottoms.contains(map[i + 1][j])) {
            return true
        }

        let possibleLefts = ["-", "F", "L"]
        let possibleBottoms = ["|", "L", "J"]

        if j > 0 && possibleLefts.contains(map[i][j - 1]) &&
           i < height - 1 && possibleBottoms.contains(map[i + 1][j]) {
            return true
        }

        return false
    }

    func isL(map: [[String]], i: Int, j: Int) -> Bool {
        let height = map.count
        let width = map[0].count

        let possibleBottoms = ["-", "F", "7", "#"]
        let possibleLefts = ["|", "7", "J", "#"]

        let restrictedRights = ["|", "F", "#", "L"]
        let restrictedTops = ["-", "L", "#", "J"]

        if (i == height - 1 || possibleBottoms.contains(map[i + 1][j])) &&
           (j == 0 || possibleLefts.contains(map[i][j - 1])) &&
           (j < width - 1 && !restrictedRights.contains(map[i][j + 1])) &&
           (i > 0 && !restrictedTops.contains(map[i - 1][j])) {
            return true
        }

        let possibleRights = ["-", "7", "J"]
        let possibleTops = ["|", "F", "7"]

        if i > 0 && possibleTops.contains(map[i - 1][j]) &&
           j < width - 1 && possibleRights.contains(map[i][j + 1]) {
            return true
        }

        return  false
    }

    func isJ(map: [[String]], i: Int, j: Int) -> Bool {
        let height = map.count
        let width = map[0].count

        let possibleBottoms = ["-", "F", "7", "#"]
        let possibleRights = ["|", "F", "L", "#"]

        let restrictedTops = ["-", "L", "#", "J"]
        let restrictedLefts = ["|", "7", "#", "J"]

        if (i == height - 1 || possibleBottoms.contains(map[i + 1][j])) &&
           (j == width - 1 || possibleRights.contains(map[i][j + 1])) &&
           (i > 0 && !restrictedTops.contains(map[i - 1][j])) &&
           (j > 0 && !restrictedLefts.contains(map[i][j - 1])) {
            return true
        }

        let possibleTops = ["|", "F", "7"]
        let possibleLefts = ["-", "F", "L"]

        if i > 0 && possibleTops.contains(map[i - 1][j]) &&
           j > 0 && possibleLefts.contains(map[i][j - 1]) {
            return true
        }

        return  false
    }

    func isVert(map: [[String]], i: Int, j: Int) -> Bool {
        let height = map.count
        let width = map[0].count

        guard i > 0 && i < height - 1 else { return false }

        if map[i - 1][j] == "|" && map[i + 1][j] == "|" {
            return true
        }

        let possibleLefts = ["|", "#", "7", "J"]
        let possibleRights = ["|", "#", "F", "L"]

        if (j == 0 || possibleLefts.contains(map[i][j - 1])) &&
           (j == width - 1 || possibleRights.contains(map[i][j + 1])) {
            return true
        }

        if map[i - 1][j] == "F" || map[i - 1][j] == "7" {
            let possibleBottoms = ["L", "|", "J"]
            if possibleBottoms.contains(map[i + 1][j]) {
                return true
            }
        }

        if map[i + 1][j] == "L" || map[i + 1][j] == "J" {
            let possibleTops = ["F", "|", "7"]
            if possibleTops.contains(map[i - 1][j]) {
                return true
            }
        }
        return  false
    }

    func isDash(map: [[String]], i: Int, j: Int) -> Bool {
        let width = map[0].count
        let height = map.count

        guard j > 0 && j < width - 1 else { return false }

        let possibleTops = ["-", "#", "L", "J"]
        let possibleBottoms = ["-", "#", "F", "7"]

        if map[i][j - 1] == "-" && map[i][j + 1] == "-" {
            return true
        }

        if (i == 0 || possibleTops.contains(map[i - 1][j])) &&
            (i == height - 1 || possibleBottoms.contains(map[i + 1][j])) {
            return true
        }

        if map[i][j - 1] == "F" || map[i][j - 1] == "L" {
            let possibleRights = ["7", "-", "J"]
            if possibleRights.contains(map[i][j + 1]) {
                return true
            }
        }

        if map[i][j + 1] == "7" || map[i][j + 1] == "J" {
            let possibleLefts = ["F", "-", "L"]
            if possibleLefts.contains(map[i][j - 1]) {
                return true
            }
        }
        return  false
    }

    func putSomethingIfPossible(map: inout [[String]], i: Int, j: Int) {
        guard map[i][j] == "." else { return }

        if isF(map: map, i: i, j: j) { map[i][j] = "F"; return }
        if is7(map: map, i: i, j: j) { map[i][j] = "7"; return }
        if isL(map: map, i: i, j: j) { map[i][j] = "L"; return }
        if isJ(map: map, i: i, j: j) { map[i][j] = "J"; return }
        if isDash(map: map, i: i, j: j) { map[i][j] = "-"; return }
        if isVert(map: map, i: i, j: j) { map[i][j] = "|"; return }
    }

    func tryManyIterations(map: [[String]]) -> [[String]]{
        var map = map
        let height = map.count
        let width = map[0].count
        var isEqual = false

        while !isEqual {
            let savedMap = map

            for i in 0..<height {
                for j in 0..<width {
                    putSomethingIfPossible(map: &map, i: i, j: j)
                }
            }

            isEqual = map == savedMap
        }

        return map
    }

    func part1() {
        map = tryManyIterations(map: map)
        print(calculatePrinting(map: map))
    }

    func part2() {
    }
}
