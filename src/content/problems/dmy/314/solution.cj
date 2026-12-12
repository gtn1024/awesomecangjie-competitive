import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let input = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = input[0]
    let modulus = input[1]
    let size = n + 1
    let partitionCount = Array<Int64>(size, { _ => 0 })
    let cornerSum = Array<Int64>(size, { _ => 0 })
    partitionCount[0] = 1

    var squareRoot: Int64 = 1
    var nextSquare = 2 * squareRoot * squareRoot
    for (current in 1..size) {
        var value: Int64 = 0
        if (current == nextSquare) {
            if (squareRoot % 2 == 1) {
                value = -2
            } else {
                value = 2
            }
            squareRoot += 1
            nextSquare = 2 * squareRoot * squareRoot
        }

        var k: Int64 = 1
        while (true) {
            let first = k * (3 * k - 1) / 2
            if (first > current) {
                break
            }
            let second = k * (3 * k + 1) / 2
            if (k % 2 == 1) {
                value += partitionCount[current - first]
                if (second <= current) {
                    value += partitionCount[current - second]
                }
            } else {
                value -= partitionCount[current - first]
                if (second <= current) {
                    value -= partitionCount[current - second]
                }
            }
            k += 1
        }
        value %= modulus
        if (value < 0) {
            value += modulus
        }
        partitionCount[current] = value

        var sum = partitionCount[current - 1] - cornerSum[current - 1]
        if (current >= 2) {
            sum += cornerSum[current - 2]
        }
        if (current >= 3) {
            sum += partitionCount[current - 3] + cornerSum[current - 3]
        }
        sum %= modulus
        if (sum < 0) {
            sum += modulus
        }
        cornerSum[current] = sum
    }

    println(cornerSum[n].toString())
}
