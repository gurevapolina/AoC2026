import Foundation
import UIKit

class ViewController: UIViewController {

    let input =
    """
    """

    let testInput =
    """
    57
    57
    55
    57
    76
    78
    57
    45
    43
    78
    43
    76
    43
    78
    57
    45
    57
    76
    43
    43
    76
    """

    override func viewDidLoad() {
        super.viewDidLoad()

        parse()
        part1()
        part2()
    }

    var strings: [String] = []
    
    var numbers: [Int] = []

    func parse() {
        strings = testInput.split(separator: "\n", omittingEmptySubsequences: true)
//        strings = input.split(separator: "\n", omittingEmptySubsequences: true)
            .map { String($0) }
        
        numbers = strings.compactMap({ Int($0)})
    }
    
    func find3Common(numbers: [Int], sortedBy: ((Int, Int)) -> Bool) -> Int {
        var dict: [Int: Int] = [:]
        for number in numbers {
            if let count = dict[number] {
                dict[number] = count + 1
            } else {
                dict[number] = 1
            }
        }
        
        return dict
            .sorted(by: { sortedBy(($0.value, $1.value)) })
            .prefix(3)
            .reduce(1, { $0 * $1.0 })
    }
    
    func part1() {
        print(find3Common(numbers: numbers, sortedBy: { $0 > $1 }))
    }

    func part2() {
        print(find3Common(numbers: numbers, sortedBy: { $0 < $1 }))
    }
}
