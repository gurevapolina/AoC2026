import Foundation
import UIKit

class ViewController: UIViewController {

    let input =
    """
    """

    let testInput =
    """
    ###################
    #@#...#@....#@....#
    #.#.#.#.###.#.#####
    #...#.#.#.#.#.#...#
    #.#####.#.#.#.#.#.#
    #....S#...#S#...#S#
    ###################

    #########################
    #@..#.#@....#@..#.#@....#
    #.###.#.#####.#.#.#####.#
    #.....#.#...#.#.#.#.#...#
    #####.#.#.###.###.#.#.###
    #....S#....S#....S#....S#
    #########################

    #########################
    #@..#...#@....#.#@......#
    #.#.#.#.#.#####.#.#.#####
    #.#...#.#.#.....#.#.....#
    #.#######.#.###.#.#####.#
    #...#...#.#...#.#.#...#.#
    #.#.#.###.###.#.#.###.#.#
    #.#....S#.....#S#...#..S#
    #########################

    """

    override func viewDidLoad() {
        super.viewDidLoad()

        parse()
        part1()
        part2()
    }

    var strings: [String] = []

    var maps: [[[String]]] = []

    func parse() {
        strings = testInput.split(separator: "\n", omittingEmptySubsequences: false)
//        strings = input.split(separator: "\n", omittingEmptySubsequences: false)
            .map { String($0) }

        var map: [[String]] = []
        for string in strings {
            if string.isEmpty {
                maps.append(map)
                map = []
            } else {
                map.append(string.map({ String($0) }))
            }
        }
    }

    struct Point: Hashable {
        let i: Int
        let j: Int
    }

    struct Node {
        let point: Point
        let length: Int
    }

    enum Direction {
        case up
        case down
        case left
        case right
    }

    func nextPoint(point: Point, direction: Direction) -> Point {
        let i = point.i
        let j = point.j
        return switch direction {
        case .up: Point(i: i - 1, j: j)
        case .down: Point(i: i + 1, j: j)
        case .left: Point(i: i, j: j - 1)
        case .right: Point(i: i, j: j + 1)
        }
    }

    func findShortestPath(map: [[String]], start: Point) -> Int {
        var visited: Set<Point> = .init()
        var queue = [Node(point: start, length: 0)]

        while !queue.isEmpty {
            let current = queue.removeFirst()

            if visited.contains(current.point) { continue }

            if map[current.point.i][current.point.j] == "S" {
                return current.length
            }

            visited.insert(current.point)

            let directions = [Direction.up, .down, .left, .right]
            for direction in directions {
                let nextPoint = nextPoint(point: current.point, direction: direction)
                if map[nextPoint.i][nextPoint.j] != "#" {
                    queue.append(Node(point: nextPoint, length: current.length + 1))
                }
            }
        }
        return 0
    }

    struct State: Hashable {
        let currentPoints: [Point]
        let length: Int
    }

    func findShortestPathForAll(map: [[String]], starts: [Point]) -> Int {
        var visited: Set<[Point]> = .init()
        var queue = [State(currentPoints: starts, length: 0)]

        while !queue.isEmpty {
            let state = queue.removeFirst()

            if state.currentPoints.allSatisfy({ map[$0.i][$0.j] == "S" }) {
                return state.length
            }

            let directions = [Direction.up, .down, .left, .right]
            for direction in directions {
                let newPoints = state.currentPoints.map { point in
                    let next = nextPoint(point: point, direction: direction)
                    return map[next.i][next.j] == "#" ? point : next
                }
                if !visited.contains(newPoints) {
                    visited.insert(newPoints)
                    queue.append(State(currentPoints: newPoints, length: state.length + 1))
                }
            }
        }
        return 0
    }

    func findStarts(map: [[String]]) -> [Point] {
        var points: [Point] = []
        for i in 0..<map.count {
            for j in 0..<map[i].count {
                if map[i][j] == "@" {
                    points.append(Point(i: i, j: j))
                }
            }
        }
        return points
    }

    func findMult(maps: [[[String]]]) -> Int {
        var result = 1
        for map in maps {
            var sum = 0
            let starts = findStarts(map: map)
            for start in starts {
                sum += findShortestPath(map: map, start: start)
            }
            result *= sum
        }
        return result
    }

    func part1() {
        print(findMult(maps: maps))
    }

    func part2() {
    }
}
