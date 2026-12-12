import std.console.*
import std.convert.*

main() {
    let reader = Console.stdIn
    let n = Int64.parse(reader.readln().getOrThrow())
    let predecessor = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let duration = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    let successor = Array<Int64>(n + 1, { _ => 0 })
    var first: Int64 = 0
    for (i in 0..n) {
        let person = i + 1
        if (predecessor[i] == 0) {
            first = person
        } else {
            successor[predecessor[i]] = person
        }
    }

    let startTime = Array<Int64>(n, { _ => 0 })
    var current = first
    var elapsed: Int64 = 0
    while (current != 0) {
        startTime[current - 1] = elapsed
        elapsed += duration[current - 1]
        current = successor[current]
    }

    for (i in 0..n) {
        if (i > 0) {
            print(" ")
        }
        print(startTime[i])
    }
    println()
}
