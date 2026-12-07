import Foundation
import UIKit

class ViewController: UIViewController {

    let input =
    """
    """

    let testInput =
    """
    7-8
    6-9,8
    1-4,6
    5-7,6,2
    9-2,4
    3-1
    8-3
    """

    override func viewDidLoad() {
        super.viewDidLoad()

        parse()
        part1()
        part2()
    }

    var strings: [String] = []
    
    var dict: [Int: Set<Int>] = [:]
    var size = 0
    
    func parse() {
//        strings = testInput.split(separator: "\n", omittingEmptySubsequences: true)
        strings = input.split(separator: "\n", omittingEmptySubsequences: true)
            .map { String($0) }
        
        for string in strings {
            let dashParts = string.split(separator: "-").map({ String($0) })
            let connections = dashParts[1].split(separator: ",").map({ String($0) }).map({ Int($0) ?? 0 })
            
            let key = Int(dashParts[0]) ?? 0
            
            for connection in connections {
                if dict[key] != nil {
                    dict[key]?.insert(connection)
                } else {
                    dict[key] = .init([connection])
                }
                
                if dict[connection] != nil {
                    dict[connection]?.insert(key)
                } else {
                    dict[connection] = .init([key])
                }
            }
        }
        
        size = Int(sqrt(Double(dict.count)))
    }
    
    func fillDiagonal(grid: inout [[Int]],
                      starting: Int,
                      startI: Int,
                      startJ: Int,
                      dict: inout [Int: Set<Int>]
    ) {
        grid[startI][startJ] = starting
        
        var i = startI + 1
        var j = startJ + 1
        
        while i < size && j < size {
            let current = grid[i - 1][j - 1]
            let adjs = dict[current] ?? .init()
            let adjs2 = adjs.map({ dict[$0] ?? .init() })
            
            var intersection = adjs2.count == 2 ? adjs2[0].intersection(adjs2[1]) : adjs2[0]
            intersection.remove(current)
            
            let next = intersection.first ?? 0
            grid[i][j] = next
            
            for elem in adjs {
                dict[next] = dict[next]?.filter({ $0 != elem })
            }
            
            adjs.forEach({
                dict[$0] = dict[$0]?.filter({ $0 != current })
            })
            
            i += 1
            j += 1
        }
    }
    
    func fillGrid(dict: [Int: Set<Int>], starting: Int) -> [[Int]] {
        var dict = dict
        var grid = Array(repeating: Array(repeating: 0, count: size), count: size)
        
        grid[0][0] = starting
        
        for j in 0..<size {
            let startWith: Int
            if j == 0 {
                startWith = starting
            } else {
                let leftElem = grid[0][j - 1]
                var adj = dict[leftElem] ?? .init()
                adj.remove(grid[1][j - 1])
                startWith = adj.first ?? 0
            }
            fillDiagonal(grid: &grid, starting: startWith, startI: 0, startJ: j, dict: &dict)
        }
        
        for i in 1..<size {
            let topElem = grid[i - 1][0]
            var adj = dict[topElem] ?? .init()
            adj.remove(grid[i - 1][1])
            let startWith = adj.first ?? 0
            fillDiagonal(grid: &grid, starting: startWith, startI: i, startJ: 0, dict: &dict)
        }
        
        return grid
    }
    
    func findMiddleElement(dict: [Int: Set<Int>]) -> Int {
        var dict = dict
        let starting = (dict.filter({ $0.value.count == 2 }).sorted(by: { $0.key < $1.key }).first?.key) ?? 0
        var grid = Array(repeating: Array(repeating: 0, count: size), count: size)
        fillDiagonal(grid: &grid, starting: starting, startI: 0, startJ: 0, dict: &dict)
        return grid[grid.count / 2][grid.count / 2]
    }
    
    func findCoordinate(elem: Int, grid: [[Int]]) -> (Int, Int) {
        for i in 0..<grid.count {
            for j in 0..<grid.count {
                if grid[i][j] == elem {
                    return (i, j)
                }
            }
        }
        return (0, 0)
    }
    
    func tryAllGrids(dict: [Int: Set<Int>]) -> (Int, Int) {
        let possibleStarts = dict.filter({ $0.value.count == 2 }).keys.sorted(by: <)
        
        let grids = possibleStarts.map { value in
            return fillGrid(dict: dict, starting: value)
        }
        
        let one = (47, 30)
        let two = (29, 59)
        let three = (56, 35)
        
        for grid in grids {
            let foundOne = findCoordinate(elem: 1, grid: grid)
            let foundTwo = findCoordinate(elem: 2, grid: grid)
            let foundThree = findCoordinate(elem: 3, grid: grid)
            
            let diffOne = (one.0 - foundOne.0, one.1 - foundOne.1)
            let diffTwo = (two.0 - foundTwo.0, two.1 - foundTwo.1)
            let diffThree = (three.0 - foundThree.0, three.1 - foundThree.1)
            
            let mirroredDiffOne = (one.0 - foundOne.1, one.1 - foundOne.0)
            let mirroredDiffTwo = (two.0 - foundTwo.1, two.1 - foundTwo.0)
            let mirroredDiffThree = (three.0 - foundThree.1, three.1 - foundThree.0)
            
            if diffOne == diffTwo && diffTwo == diffThree {
                let found2026 = findCoordinate(elem: 2026, grid: grid)
                return (found2026.0 + diffOne.0, found2026.1 + diffOne.1)
            }
            
            if mirroredDiffOne == mirroredDiffTwo && mirroredDiffTwo == mirroredDiffThree {
                let found2026 = findCoordinate(elem: 2026, grid: grid)
                return (found2026.0 + mirroredDiffOne.1, found2026.1 + mirroredDiffOne.0)
            }
        }
        
        return (0, 0)
    }
    
    func part1() {
        print(findMiddleElement(dict: dict))
    }

    func part2() {
        print(tryAllGrids(dict: dict))
    }
}
