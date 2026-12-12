import std.env.*

var gdata = Array<Byte>(0, { _ => 0 })
var gpos: Int64 = 0

func nextInt(): Int64 {
    while (gpos < gdata.size && Int64(gdata[gpos]) <= 32) { gpos += 1 }
    var x: Int64 = 0
    while (gpos < gdata.size && Int64(gdata[gpos]) > 32) {
        x = x * 10 + Int64(gdata[gpos]) - 48
        gpos += 1
    }
    return x
}

var a = Array<Int64>(0, { _ => 0 })
var n: Int64 = 0
var k: Int64 = 0

func check(m: Int64): Bool {
    var cuts: Int64 = 0
    for (i in 0..n) {
        cuts += (a[i] + m - 1) / m - 1
        if (cuts > k) { return false }
    }
    return true
}

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    n = nextInt()
    k = nextInt()
    a = Array<Int64>(n, { _ => nextInt() })
    var lo: Int64 = 1
    var hi: Int64 = 1
    for (i in 0..n) {
        if (a[i] > hi) { hi = a[i] }
    }
    while (lo < hi) {
        let mid = (lo + hi) / 2
        if (check(mid)) {
            hi = mid
        } else {
            lo = mid + 1
        }
    }
    println(lo)
}
