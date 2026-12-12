import std.env.*
import std.convert.*

var x: Int64 = 0
var y: Int64 = 0
var a: Int64 = 0
var b: Int64 = 0

func check(k: Int64): Bool {
    var p = x
    var j: Int64 = 0
    while (j <= k) {
        if (p >= y) {
            break
        }
        let d = y - p
        if ((k - j) <= (d - 1) / b) {
            return true
        }
        if (p > y / a) {
            break
        }
        p = p * a
        j += 1
    }
    return false
}

main() {
    let reader = getStdIn()
    let inp = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    x = inp[0]
    y = inp[1]
    a = inp[2]
    b = inp[3]
    var lo: Int64 = 0
    var hi: Int64 = (y - 1 - x) / b + 64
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
