import std.console.*
import std.convert.*

let MOD: Int64 = 998244353

func solve(reader: ConsoleReader): Int64 {
    let nm = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = nm[0]
    let m = nm[1]
    let remaining = n - m + 1

    var answer: Int64 = 1
    var d: Int64 = 1
    while (d < m) {
        let factor = (1 + d * (2 * remaining + d - 1)) % MOD
        answer = answer * factor % MOD
        d += 1
    }
    return answer
}

main() {
    let reader = Console.stdIn
    let firstLine = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let t = firstLine[1]
    for (_ in 0..t) {
        println(solve(reader))
    }
}
