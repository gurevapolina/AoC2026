import Foundation
import UIKit

class ViewController: UIViewController {

    let input =
    """
    """

    let testInput =
    """
    #######
    #######
    #######
    #######
    #######
    #######
    #######
    """

    override func viewDidLoad() {
        super.viewDidLoad()

        parse()
        part1()
        part2()
    }

    var strings: [String] = []
    
    var map: [[String]] = []
    
    struct Pos {
        let i: Int
        let j: Int
    }

    func parse() {
        strings = testInput.split(separator: "\n", omittingEmptySubsequences: true)
//        strings = input.split(separator: "\n", omittingEmptySubsequences: true)
            .map { String($0) }
        
        map = strings.map({ $0.map({ String($0) }) })
        
    }
    
    func isSquareExist(map: [[String]], pos1: Pos, pos2: Pos) -> Bool {
        let width = map.first?.count ?? 0
        let height = map.count
        
        let indecies = [
            Pos(i: pos1.i, j: pos1.j),
            Pos(i: pos2.i, j: pos2.j),
            Pos(i: pos2.i + (pos2.j - pos1.j), j: pos2.j - (pos2.i - pos1.i)),
            Pos(i: pos1.i + (pos2.j - pos1.j), j: pos1.j - (pos2.i - pos1.i))
        ]
        
        guard indecies.allSatisfy({
            $0.i >= 0 &&
            $0.j >= 0 &&
            $0.i < height &&
            $0.j < width &&
            map[$0.i][$0.j] == "#"
        }) else { return false }
        
        return true
    }
    
    func countAllPairs(map: [[String]], pos: Pos, isPart2: Bool) -> Int {
        let width = map.first?.count ?? 0
        let height = map.count
        
        let iMax = isPart2 ? height - 1 : pos.i
        
        var count = 0
        for i in pos.i...iMax {
            for j in pos.j + 1...width - 1 {
                if map[i][j] == "#", isSquareExist(map: map, pos1: pos, pos2: Pos(i: i, j: j)) {
                    count += 1
                }
            }
        }
        return count
    }
    
    func countAllSquares(map: [[String]], isPart2: Bool = false) -> Int {
        let width = map.first?.count ?? 0
        let height = map.count
        
        var count = 0
        for i in 0..<height - 1 {
            for j in 0..<width - 1 {
                if map[i][j] == "#" {
                    count += countAllPairs(map: map, pos: Pos(i: i, j: j), isPart2: isPart2)
                }
            }
        }
        
        return count
    }
    
    func part1() {
        print(countAllSquares(map: map))
    }

    func part2() {
        print(countAllSquares(map: map, isPart2: true))
    }
}
