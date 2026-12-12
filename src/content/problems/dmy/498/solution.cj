import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var s0: Int64 = 0
    var s1: Int64 = 0
    var s2: Int64 = 0
    var i: Int64 = 0
    while (i < n) {
        let g0 = max(s0, max(s1, s2))
        let g1 = max(s0, s2) + a[i]
        let g2 = max(s0, s1) + b[i]
        s0 = g0
        s1 = g1
        s2 = g2
        i += 1
    }
    println(max(s0, max(s1, s2)))
}
