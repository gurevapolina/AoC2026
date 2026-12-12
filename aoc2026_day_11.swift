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
        case append(Int128)
        case subtractFrom(Int128)
    }

    enum Condition {
        case moreThan(Int128)
        case lessThan(Int128)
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
            case ("acc", "+", _): .append(Int128(spaceSplit[2]) ?? 0)
            case (_, "-", "acc"): .subtractFrom(Int128(spaceSplit[0]) ?? 0)
            default: .append(0)
            }

            var condition: Condition?
            if ifSplit.count > 1 {
                let spaceSplit = ifSplit[1].split(separator: " ").map({ String($0) })
                condition = switch (spaceSplit[0], spaceSplit[1], spaceSplit[2]) {
                case ("acc", ">", _): .moreThan(Int128(spaceSplit[2]) ?? 0)
                case ("acc", "<", _): .lessThan(Int128(spaceSplit[2]) ?? 0)
                default: nil
                }
            }

            return Instruction(operation: operation, condition: condition)
        })
    }

    func executeInstruction(instruction: Instruction, number: Int128) -> Int128 {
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

    func executeReversed(instruction: Instruction, number: Int128) -> Int128 {
        switch instruction.operation {
        case .append(let int): return number - int
        case .subtractFrom(let int): return int - number
        }
    }

    func executeInstructions(instructions: [Instruction], starting: Int128) -> Int128 {
        var result = starting
        for instruction in instructions {
            result = executeInstruction(instruction: instruction, number: result)
        }
        return result
    }

    func mergedRanges(ranges: [ClosedRange<Int128>]) -> [ClosedRange<Int128>] {
        guard let first = ranges.min(by: { $0.lowerBound < $1.lowerBound }) else {
            return []
        }
        let sorted = ranges.sorted { $0.lowerBound < $1.lowerBound }
        var result = [first]

        for range in sorted.dropFirst() {
            let last = result[result.count - 1]
            if range.lowerBound <= last.upperBound + 1 {
                let merged = last.lowerBound...max(last.upperBound, range.upperBound)
                result[result.count - 1] = merged
            } else {
                result.append(range)
            }
        }
        return result
    }

    func reverseEngineer(instructions: [Instruction], starting: Int128) -> Int128 {
        let instructions = Array(instructions.reversed())

        var ranges: [ClosedRange<Int128>] = [starting...starting]

        for instruction in instructions {
            var newRanges: [ClosedRange<Int128>] = []
            for range in ranges {
                let previousBounds = [executeReversed(instruction: instruction, number: range.lowerBound),
                                     executeReversed(instruction: instruction, number: range.upperBound)].sorted(by: <)
                let previousRange: ClosedRange<Int128> = previousBounds[0]...previousBounds[1]

                switch instruction.condition {
                case .lessThan(let int):
                    let int = Int128(int)
                    if previousRange.upperBound < int {
                        newRanges.append(previousRange)

                        if range.upperBound >= int {
                            newRanges.append(max(int, range.lowerBound)...range.upperBound)
                        }
                        continue
                    }
                    if previousRange.contains(int) {
                        if previousRange.lowerBound < int {
                            newRanges.append(previousRange.lowerBound...(int - 1))
                        }
                        if range.upperBound >= int {
                            newRanges.append(max(int, range.lowerBound)...range.upperBound)
                        }
                    } else {
                        if range.upperBound >= int {
                            newRanges.append(max(int, range.lowerBound)...range.upperBound)
                        }
                    }

                case .moreThan(let int):
                    if previousRange.upperBound > int {
                        if previousRange.lowerBound > int {
                            newRanges.append(previousRange)
                        } else {
                            newRanges.append((int + 1)...previousRange.upperBound)
                        }

                        if range.lowerBound <= int {
                            newRanges.append(range.lowerBound...min(int, range.upperBound))
                        }
                        continue
                    }
                    if range.lowerBound <= int {
                        newRanges.append(range.lowerBound...min(int, range.upperBound))
                    }

                case .none:
                    newRanges.append(previousRange)
                }
            }

            ranges = mergedRanges(ranges: newRanges)
        }

        return ranges.reduce(0, { $0 + Int128($1.count) })
    }

    func part1() {
        print(executeInstructions(instructions: instructions, starting: 2026))
    }

    func part2() {
        print(reverseEngineer(instructions: instructions, starting: 2026))
    }
}

