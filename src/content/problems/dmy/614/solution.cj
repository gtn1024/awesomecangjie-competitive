import std.env.*
import std.convert.*
import std.sort.*

main() {
    let reader = getStdIn()
    let nm = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let m = nm[1]
    let reqs = Array<Array<Int64>>(m, { _ => Array<Int64>(0, { _ => 0 }) })
    for (i in 0..m) {
        reqs[i] = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    }
    sort(reqs, key: { r: Array<Int64> => r[1] })
    var ans: Int64 = 0
    var cur: Int64 = -1
    for (r in reqs) {
        if (cur < r[0]) {
            ans += 1
            cur = r[1] - 1
        }
    }
    println(ans)
}
