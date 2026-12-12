import std.env.*
import std.sort.*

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

func solve() {
    let n = nextInt()
    let a = Array<Int64>(n, { _ => 0 })
    let b = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) { a[i] = nextInt() }
    for (i in 0..n) { b[i] = nextInt() }
    sort(a, descending: true)
    sort(b, descending: true)
    let pa = Array<Int64>(n + 1, { _ => 0 })
    let pb = Array<Int64>(n + 1, { _ => 0 })
    for (i in 0..n) {
        pa[i + 1] = pa[i] + a[i]
        pb[i + 1] = pb[i] + b[i]
    }

    func check(k: Int64): Bool {
        let s = n + k
        let m = s - s / 4
        var ours: Int64 = 0
        if (m <= k) {
            ours = 100 * m
        } else {
            ours = 100 * k + pa[m - k]
        }
        let bn = if (m < n) { m } else { n }
        return ours >= pb[bn]
    }

    var lo: Int64 = 0
    var hi: Int64 = n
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

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    let t = nextInt()
    for (_ in 0..t) {
        solve()
    }
}
