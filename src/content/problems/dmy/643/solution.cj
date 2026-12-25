import std.env.*
import std.sort.*

var gdata = Array<Byte>(0, { _ => 0 })
var gpos: Int64 = 0

func nextInt(): Int64 {
    while (gpos < gdata.size && Int64(gdata[gpos]) <= 32) { gpos += 1 }
    var x: Int64 = 0
    var neg = false
    if (gpos < gdata.size && gdata[gpos] == UInt8(45)) { neg = true; gpos += 1 }
    while (gpos < gdata.size && Int64(gdata[gpos]) > 32) {
        x = x * 10 + Int64(gdata[gpos]) - 48
        gpos += 1
    }
    if (neg) { return -x }
    return x
}

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    let n = nextInt()
    let a = Array<Int64>(n, { _ => 0 })
    let b = Array<Int64>(n, { _ => 0 })
    let c = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) { a[i] = nextInt() }
    for (i in 0..n) { b[i] = nextInt() }
    for (i in 0..n) { c[i] = nextInt() }
    sort(c)

    let v = Array<Int64>(n, { _ => 0 })
    let tmp = Array<Int64>(n, { _ => 0 })
    let cnt = Array<Int64>(1024, { _ => 0 })

    let cmax = c[n - 1]
    func check(t: Int64): Bool {
        for (i in 0..n) {
            let val = a[i] + t * b[i]
            v[i] = if (val > cmax) { cmax } else { val }
        }
        var src = v
        var dst = tmp
        var shift = 0
        for (_ in 0..3) {
            for (k in 0..1024) { cnt[k] = 0 }
            for (i in 0..n) {
                cnt[(src[i] >> shift) & 1023] += 1
            }
            var sum: Int64 = 0
            for (k in 0..1024) {
                let s = sum
                sum += cnt[k]
                cnt[k] = s
            }
            for (i in 0..n) {
                let x = src[i]
                let bucket = (x >> shift) & 1023
                dst[cnt[bucket]] = x
                cnt[bucket] += 1
            }
            let swapArr = src
            src = dst
            dst = swapArr
            shift += 10
        }
        for (i in 0..n) {
            if (src[i] < c[i]) { return false }
        }
        return true
    }

    let hiMax: Int64 = 1000000000
    if (!check(hiMax)) {
        println(-1)
    } else if (check(0)) {
        println(0)
    } else {
        var lo: Int64 = 1
        var hi: Int64 = hiMax
        while (lo < hi) {
            let mid = lo + (hi - lo) / 2
            if (check(mid)) {
                hi = mid
            } else {
                lo = mid + 1
            }
        }
        println(lo)
    }
}
