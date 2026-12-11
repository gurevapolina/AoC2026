import Foundation
import UIKit

class ViewController: UIViewController {

    let input =
    """
    """

    let testInput =
    """
    acc = acc + 48 if acc < 460
    acc = 1538 - acc
    acc = 2109 - acc if acc > 1055
    acc = acc + 513
    acc = acc + -8 if acc > 1554
    acc = 3937 - acc
    acc = 4773 - acc if acc > 2385
    acc = acc + 1 if acc > 2380
    acc = 4765 - acc if acc < 2382
    acc = acc + -1 if acc < 2384
    acc = 4769 - acc if acc < 2385
    acc = acc + -359
    """

    override func viewDidLoad() {
        super.viewDidLoad()

        parse()
        part1()
        part2()
    }

    var strings: [String] = []
    
    enum Operation {
        case append(Int64)
        case subtractFrom(Int64)
    }
    
    enum Condition {
        case moreThan(Int64)
        case lessThan(Int64)
    }
    
    struct Instruction {
        let operation: Operation
        let condition: Condition?
    }
    
    var instructions: [Instruction] = []

    func parse() {
        strings = testInput.split(separator: "\n", omittingEmptySubsequences: true)
//        strings = input.split(separator: "\n", omittingEmptySubsequences: true)
            .map { String($0) }
        
        
        instructions = strings.map({ string in
            let ifSplit = string.split(separator: " if ").map({ String($0) })
            
            let equalSplit = ifSplit[0].split(separator: " = ").map({ String($0) })
            let spaceSplit = equalSplit[1].split(separator: " ").map({ String($0) })
            let operation: Operation = switch (spaceSplit[0], spaceSplit[1], spaceSplit[2]) {
            case ("acc", "+", _): .append(Int64(spaceSplit[2]) ?? 0)
            case (_, "-", "acc"): .subtractFrom(Int64(spaceSplit[0]) ?? 0)
            default: .append(0)
            }
            
            var condition: Condition?
            if ifSplit.count > 1 {
                let spaceSplit = ifSplit[1].split(separator: " ").map({ String($0) })
                condition = switch (spaceSplit[0], spaceSplit[1], spaceSplit[2]) {
                case ("acc", ">", _): .moreThan(Int64(spaceSplit[2]) ?? 0)
                case ("acc", "<", _): .lessThan(Int64(spaceSplit[2]) ?? 0)
                default: nil
                }
            }
            
            return Instruction(operation: operation, condition: condition)
        })
    }
    
    func executeInstruction(instruction: Instruction, number: Int64) -> Int64 {
        switch instruction.condition {
        case .moreThan(let int):
            if number <= int {
                return number
            }
        case .lessThan(let int):
            if number >= int {
                return number
            }
        case .none:
            break
        }
        
        switch instruction.operation {
        case .append(let int):
            return number + int
        case .subtractFrom(let int):
            return int - number
        }
    }
    
    func executeInstructions(instructions: [Instruction], starting: Int64) -> Int64 {
        var result = starting
        for instruction in instructions {
            result = executeInstruction(instruction: instruction, number: result)
        }
        return result
    }
    
    func part1() {
        print(executeInstructions(instructions: instructions, starting: 2026))
    }

    func part2() {
    }
}
 
