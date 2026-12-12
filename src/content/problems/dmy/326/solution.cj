import std.console.*
import std.convert.*

main() {
    let reader = Console.stdIn
    let n = Int64.parse(reader.readln().getOrThrow())
    let permutation = Array<Int64>(n, { _ => 1 })

    var queries: Int64 = 0
    var capacity: Int64 = 1
    while (capacity < n) {
        queries += 1
        capacity *= 2
    }

    var bitValue: Int64 = 1
    for (_ in 0..queries) {
        let query = StringBuilder()
        for (value in 0..n) {
            if (value / bitValue % 2 == 1) {
                query.append(r'1')
            } else {
                query.append(r'0')
            }
        }
        print("? ${query.toString()}\n", flush: true)

        let response = reader.readln().getOrThrow().toRuneArray()
        for (i in 0..n) {
            if (response[i] == r'1') {
                permutation[i] += bitValue
            }
        }
        bitValue *= 2
    }

    let answer = StringBuilder()
    answer.append("!")
    for (value in permutation) {
        answer.append(" ")
        answer.append(value)
    }
    answer.append("\n")
    print(answer.toString(), flush: true)
}
