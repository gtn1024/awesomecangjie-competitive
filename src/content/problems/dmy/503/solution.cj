import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let m: Int64 = 200002
    let sum = Array<Int64>(m, { _ => 0 })
    for (x in a) {
        sum[x] += x
    }
    var prev: Int64 = 0
    var cur: Int64 = 0
    var v: Int64 = 1
    while (v < m) {
        var nxt = prev + sum[v]
        if (cur > nxt) {
            nxt = cur
        }
        prev = cur
        cur = nxt
        v += 1
    }
    println(cur)
}
