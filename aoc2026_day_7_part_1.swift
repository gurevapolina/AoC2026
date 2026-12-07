import Foundation
import UIKit

class ViewController: UIViewController {

    let input =
    """
    """

    let testInput =
    """
    A is at 10606,13707
    B is +17,-161 from A
    C is -91,+60 from D
    E is at 10379,13888
    G is +0,-0 from H
    SHOVEL is between F and C
    F is at 9960,13817
    D is between E and B
    """

    override func viewDidLoad() {
        super.viewDidLoad()

        parse()
        part1()
        part2()
    }

    var strings: [String] = []
    
    enum Location {
        case from(x: Int, y: Int, node: String)
        case between(node1: String, node2: String)
    }
    
    var posDict: [String: (Int, Int)] = [:]
    var rulesDict: [String: Location] = [:]
    
    func parse() {
        strings = testInput.split(separator: "\n", omittingEmptySubsequences: true)
//        strings = input.split(separator: "\n", omittingEmptySubsequences: true)
            .map { String($0) }
        
        strings.forEach({ string in
            let spaceSplit = string.split(separator: " ").map({ String($0) })
            let name = spaceSplit[0]

            if string.contains("is at") {
                let commaSplit = (spaceSplit.last ?? "").split(separator: ",").map({ Int(String($0)) ?? 0 })
                posDict[name] = (commaSplit[0], commaSplit[1])
            }
            if string.contains("from") {
                let commaSplit = (spaceSplit[2]).split(separator: ",").map({ Int(String($0)) ?? 0 })
                let fromName = spaceSplit[spaceSplit.count - 1]
                rulesDict[name] = .from(x: commaSplit[0], y: commaSplit[1], node: fromName)
            }
            if string.contains("between") {
                rulesDict[name] = .between(node1: spaceSplit[3], node2: spaceSplit[5])
            }
        })
    }
    
    func findPositions(starting: String) {
        var unresolved: [String] = [starting]
        
        while !unresolved.isEmpty {
            let elem = unresolved[0]
            
            if posDict[elem] != nil {
                continue
            }
            
            switch rulesDict[elem] {
            case .from(let x, let y, let dep):
                if let pos = posDict[dep] {
                    posDict[elem] = (pos.0 + x, pos.1 + y)
                    unresolved.removeFirst()
                } else {
                    unresolved.insert(dep, at: 0)
                }
                
            case .between(let node1, let node2):
                if let pos1 = posDict[node1] {
                    if let pos2 = posDict[node2] {
                        posDict[elem] = ((pos1.0 + pos2.0) / 2, (pos1.1 + pos2.1) / 2)
                        unresolved.removeFirst()
                    } else {
                        unresolved.insert(node2, at: 0)
                    }
                    continue
                } else {
                    unresolved.insert(node1, at: 0)
                    if posDict[node2] == nil {
                        unresolved.insert(node2, at: 0)
                    }
                }
            case .none:
                continue
            }
        }
    }
    
    func part1() {
        findPositions(starting: "SHOVEL")
        print(posDict["SHOVEL"])
    }

    func part2() {
    }
}
