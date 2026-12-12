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

var ls = Array<Int64>(0, { _ => 0 })
var rs = Array<Int64>(0, { _ => 0 })
var n: Int64 = 0

func check(k: Int64): Bool {
    var lo: Int64 = 0
    var hi: Int64 = 0
    for (i in 0..n) {
        lo = max(ls[i], lo - k)
        hi = min(rs[i], hi + k)
        if (lo > hi) {
            return false
        }
    }
    return true
}

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    let t = nextInt()
    for (_ in 0..t) {
        n = nextInt()
        ls = Array<Int64>(n, { _ => 0 })
        rs = Array<Int64>(n, { _ => 0 })
        for (i in 0..n) {
            ls[i] = nextInt()
            rs[i] = nextInt()
        }
        var l: Int64 = 0
        var r: Int64 = 1000000000
        while (l < r) {
            let mid = (l + r) / 2
            if (check(mid)) {
                r = mid
            } else {
                l = mid + 1
            }
        }
        println(l)
    }
}
