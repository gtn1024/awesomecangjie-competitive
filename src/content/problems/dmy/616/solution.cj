import std.env.*
import std.convert.*

func solve(reader: ConsoleReader) {
    reader.readln().getOrThrow()
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var sum: Int64 = 0
    var negCnt: Int64 = 0
    var minAbs: Int64 = 1000000000000
    for (x in a) {
        let ax = if (x < 0) { -x } else { x }
        sum += ax
        if (x < 0) { negCnt += 1 }
        if (ax < minAbs) { minAbs = ax }
    }
    if (negCnt % 2 == 1) {
        sum -= 2 * minAbs
    }
    println(sum)
}

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        solve(reader)
    }
}
