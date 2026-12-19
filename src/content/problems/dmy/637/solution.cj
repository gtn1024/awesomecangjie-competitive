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

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    let n = nextInt()
    let m = nextInt()
    let mod: Int64 = 998244353
    var ok = true
    var k = m
    var p: Int64 = 1
    var q: Int64 = 1
    var prev = nextInt()
    if (prev != 0) { ok = false }
    for (_ in 1..n) {
        let cur = nextInt()
        if (ok) {
            let d = cur - prev
            if (d < 0 || d > m) {
                ok = false
            } else if (d == k) {
                p = (p + q) % mod
            } else if (d < k) {
                q = p
                p = 2 * p % mod
                k = d
            }
        }
        prev = cur
    }
    if (ok) {
        println((k * p + q) % mod)
    } else {
        println(0)
    }
}
