import std.env.*
import std.convert.*

var n: Int64 = 0
var l: Int64 = 0
var k: Int64 = 0
var a = Array<Int64>(0, { _ => 0 })

func check(x: Int64): Bool {
    var prev: Int64 = 0
    var cnt: Int64 = 0
    for (i in 0..n) {
        if (cnt < k && a[i] - prev >= x) {
            cnt += 1
            prev = a[i]
        }
    }
    return cnt == k && l - prev >= x
}

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    n = first[0]
    l = first[1]
    k = Int64.parse(reader.readln().getOrThrow())
    a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var lo: Int64 = 1
    var hi: Int64 = l
    while (lo < hi) {
        let mid = (lo + hi + 1) / 2
        if (check(mid)) {
            lo = mid
        } else {
            hi = mid - 1
        }
    }
    println(lo)
}
