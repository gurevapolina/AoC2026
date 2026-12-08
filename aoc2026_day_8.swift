import Foundation
import UIKit

class ViewController: UIViewController {

    let input =
    """
    """

    let testInput =
    """
    Seed: abcde
    Password start: 60
    Password length: 8
    """

    override func viewDidLoad() {
        super.viewDidLoad()

        parse()
        part1()
        part2()
    }

    var strings: [String] = []

    var seed: [String] = []
    var start: Int = 0
    var length: Int = 0

    func parse() {
        strings = testInput.split(separator: "\n", omittingEmptySubsequences: true)
//        strings = input.split(separator: "\n", omittingEmptySubsequences: true)
            .map { String($0) }

        let string = String(strings[0].split(separator: " ").last ?? "")
        start = Int(String(strings[1].split(separator: " ").last ?? "")) ?? 0
        length = Int(String(strings[2].split(separator: " ").last ?? "")) ?? 0

        seed = string.map({ String($0) })
    }

    func build(seed: [String], start: Int, len: Int) -> String{
        let nForStart = Int(round((-1.0 + sqrt(1.0 + 8.0 * Double(start - seed.count))) / 2.0))
        let nForEnd = Int(round((-1.0 + sqrt(1.0 + 8.0 * Double(start + len - seed.count))) / 2.0))

        var array = seed
        var curentAddition = [array.removeFirst()]
        var prefixIndex = 0
        array += curentAddition

        while array.count < nForEnd * 2 {
            curentAddition = produceNextString(string: curentAddition,
                                               prefix: [array[prefixIndex], array[prefixIndex + 1]])
            array += curentAddition
            prefixIndex += 2
        }

        if nForStart != nForEnd {
            let firstString = makeString(n: nForStart, prefixes: array)
            let secondString = makeString(n: nForEnd, prefixes: array)

            let lastIndexInPrev = nForStart * (nForStart + 1) / 2
            let firstPart = Array(firstString.suffix(lastIndexInPrev - start + seed.count + 1)).joined()
            let secondPart = Array(secondString.prefix(len - firstPart.count)).joined()

            return firstPart + secondPart
        } else {
            let lastIndexInPrev = (nForStart + 1) * (nForStart + 2) / 2
            let string = makeString(n: nForStart + 1, prefixes: array)
            let cut = Array(string.suffix(lastIndexInPrev - start + seed.count + 1))
            let result = cut.prefix(len).joined()
            return result
        }
    }

    func produceNextString(string: [String], prefix: [String]) -> [String] {
        return prefix.reversed() + Array(string.prefix(string.count - 1))
    }

    func makeString(n: Int, prefixes: [String]) -> [String] {
        let array = Array(prefixes.prefix((n - 1) * 2))
        let reversed = Array(array.reversed())
        return Array(reversed.prefix(n))
    }

    func part1() {
        print(build(seed: seed, start: start, len: length))
    }

    func part2() {
        print(build(seed: seed, start: start + 100000000000000, len: length))
    }
}
