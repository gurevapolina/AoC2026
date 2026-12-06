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
    
    func parse() {
        strings = testInput.split(separator: "\n", omittingEmptySubsequences: true)
//        strings = input.split(separator: "\n", omittingEmptySubsequences: true)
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
    }
    
    func findMiddleElement(dict: inout [Int: Set<Int>]) -> Int {
        let size = Int(sqrt(Double(dict.count)))
        var current = dict.filter({ $0.value.count == 2 }).sorted(by: { $0.key < $1.key }).first?.key ?? 0
        
        var i = 0
        
        while i < size / 2 {
            let adjs = dict[current] ?? .init()
            let adjs2 = adjs.map({ dict[$0] ?? .init() })
            
            var intersection = Set<Int>()
            for j in 1..<adjs2.count {
                intersection = adjs2[j - 1].intersection(adjs2[j])
            }
    
            intersection.remove(current)
            let next = intersection.first ?? 0
            
            for elem in adjs {
                dict[next] = dict[next]?.filter({ $0 != elem })
            }
            
            adjs.forEach({
                dict[$0] = dict[$0]?.filter({ $0 != current })
                dict[$0] = dict[$0]?.filter({ $0 != next })
            })
            
            current = next
            
            i += 1
        }
        
        return current
    }
    
    func part1() {
        print(findMiddleElement(dict: &dict))
    }

    func part2() {
    }
}
