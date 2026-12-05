import Foundation
import UIKit

class ViewController: UIViewController {

    let input =
    """
    """

    let testInput =
    """
    [9] [*9] [/2] [1->9] [oct] [bksp]
    """

    override func viewDidLoad() {
        super.viewDidLoad()

        parse()
        part1()
        part2()
    }

    var strings: [String] = []
    
    enum Command {
        case append(Int)
        case multiply(by: Int)
        case divide(by: Int)
        case replace(num: Int, with: Int)
        case octal
        case remove
    }
    
    var buttons: [Command] = []

    func parse() {
        strings = testInput.split(separator: "\n", omittingEmptySubsequences: true)
//        strings = input.split(separator: "\n", omittingEmptySubsequences: true)
            .map { String($0) }
        
        let splits: [String] = (strings.first ?? "").split(separator: " ").map({ String($0) })
            
        buttons = splits.map({ str -> Command in
            if str.contains("oct") {
                return .octal
            }
            if str.contains("*") {
                let number = Int(String(str.dropFirst(2).dropLast())) ?? 0
                return .multiply(by: number)
            }
            if str.contains("/") {
                let number = Int(String(str.dropFirst(2).dropLast())) ?? 0
                return .divide(by: number)
            }
            if str.contains("bksp") {
                return .remove
            }
            if str.contains("->") {
                let splits = str.split(separator: "->").map({ String($0) })
                let first = Int(splits[0].dropFirst()) ?? 0
                let second = Int(splits[1].dropLast()) ?? 0
                return .replace(num: first, with: second)
            }
            let number = Int(String(str.dropFirst().dropLast())) ?? 0
            return .append(number)
        })
    }
    
    func append(num: Int, current: Int) -> Int {
        if current == 0 {
            return num
        }
        var newValue = current
        newValue *= 10
        newValue += num
        return newValue
    }
    
    func replace(num: Int, with: Int, current: Int) -> Int {
        var toStr = String(current)
        toStr = toStr.replacingOccurrences(of: String(num), with: String(with))
        return Int(toStr) ?? 0
    }
    
    func execute(command: Command, current: Int) -> Int {
        switch command {
        case let .append(num):
            return append(num: num, current: current)
        case let .multiply(by: num):
            return current * num
        case let .divide(by: num):
            return current / num
        case let .replace(digit, with: num):
            return replace(num: digit, with: num, current: current)
        case .remove:
            return current / 10
        case .octal:
            return Int(String(current, radix: 8)) ?? 0
        }
    }
    
    func execAllPermutationsMax3(current: Int,
                                 currentCommands: [Command],
                                 commands: [Command],
                                 set: inout Set<Int>) {
        if currentCommands.count > 3 {
            return
        }
        
        var newValue = current
        if currentCommands.count > 0 {
            newValue = execute(command: currentCommands[currentCommands.count - 1], current: newValue)
        }
        
        set.insert(newValue)

        for command in commands {
            execAllPermutationsMax3(current: newValue, currentCommands: currentCommands + [command], commands: commands, set: &set)
        }
    }
    
    func countAllPermutations(commands: [Command]) -> Int {
        var set: Set<Int> = .init()
        var queue: [Int] = [0]
        
        while !queue.isEmpty {
            let current = queue[0]
            set.insert(current)
            
            for command in commands {
                let possibleValue = execute(command: command, current: current)
    
                if String(possibleValue).count <= 4 && !queue.contains(possibleValue) && !set.contains(possibleValue) {
                    queue.append(possibleValue)
                }
            }
            queue.removeFirst()
            
        }
        return set.reduce(0, { $0 + $1 })
    }
    
    func part1() {
        var set: Set<Int> = .init()
        execAllPermutationsMax3(current: 0, currentCommands: [], commands: buttons, set: &set)
        print(set.reduce(0, { $0 + $1 }))
    }

    func part2() {
        print(countAllPermutations(commands: buttons))
    }
}
