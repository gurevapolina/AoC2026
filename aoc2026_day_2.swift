import Foundation
import UIKit

class ViewController: UIViewController {

    let input =
    """
    """

    let testInput =
    """
    rybryb
    """

    override func viewDidLoad() {
        super.viewDidLoad()

        parse()
        part1()
        part2()
    }

    var strings: [String] = []
    
    var program: [String] = []
    var map = ["r": 6, "o": 1, "y": 2, "g": 3, "b": 4, "v": 5]

    func parse() {
        strings = testInput.split(separator: "\n", omittingEmptySubsequences: true)
//        strings = input.split(separator: "\n", omittingEmptySubsequences: true)
            .map { String($0) }
        
        program = (strings.first ?? "").map({ String($0) })
    }
    
    func countSteps(map: [String: Int], program: [String]) -> Int {
        var currentIndex = 0
        var count = 0
        
        for str in program {
            let targetIndex = map[str] ?? 0
            count += mapSteps(current: currentIndex, target: targetIndex, map: map)
            currentIndex = targetIndex
        }
        
        return count
    }
    
    func mapSteps(current: Int, target: Int, map: [String: Int]) -> Int {
        if target > current {
            return target - current
        }
        if target == current {
            return map.keys.count
        }
        if target < current {
            return target + map.keys.count - current
        }
        return 0
    }
    
    func rearrangeProgram(program: [String], map: [String: Int]) -> [String] {
        return program.sorted(by: { map[$0] ?? 0 > map[$1] ?? 0 })
    }
    
    func part1() {
        print(countSteps(map: map, program: program))
    }

    func part2() {
        let newProgram = rearrangeProgram(program: program, map: map)
        print(countSteps(map: map, program: newProgram))
    }
}
