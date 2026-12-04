import Foundation
import UIKit

class ViewController: UIViewController {

    let input =
    """
    """

    let testInput =
    """
    rro??
    ?g
    ?g???
    ??r?????
    ??g?
    ??
    yy?v?o
    ???v
    b?g??
    ?y??v?or
    ????r?o
    ??
    ?????
    ?r??v?r
    """

    override func viewDidLoad() {
        super.viewDidLoad()

        parse()
        part1()
        part2()
    }

    var strings: [String] = []


    func parse() {
        strings = testInput.split(separator: "\n", omittingEmptySubsequences: true)
//        strings = input.split(separator: "\n", omittingEmptySubsequences: true)
            .map { String($0) }

    }

    func matchesSize(string: String, size: Int) -> Bool {
        var splits: [String] = []
        var str = string

        while !str.isEmpty {
            var prefix = String(str.prefix(size))
            str.removeFirst(prefix.count)

            prefix += String(Array(repeating: "?", count: size - prefix.count).joined())
            splits.append(prefix)
        }

        for i in 1...size {
            let letters = splits.map({ String($0.prefix(i)) }).compactMap({ $0.last })
            let set = Set(letters)

            if set.count == 1 {
                continue
            }
            if set.count == 2 && set.contains("?") {
                continue
            }

            return false
        }
        return true
    }

    func countMoney(string: String) -> Int {
        return (1...string.count).first(where: { matchesSize(string: string, size: $0) }) ?? 0
    }

    func countAllMoney(strings: [String]) -> Int {
        return strings.reduce(0, { $0 + countMoney(string: $1) })
    }

    func part1() {
        print(countAllMoney(strings: strings))
    }

    func part2() {
        print(countMoney(string: strings.joined()))
    }
}
