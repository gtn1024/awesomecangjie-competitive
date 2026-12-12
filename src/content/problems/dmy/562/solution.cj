import std.env.*

var gdata = Array<Byte>(0, { _ => 0 })
var gpos: Int64 = 0

func nextInt(): Int64 {
    while (gpos < gdata.size && Int64(gdata[gpos]) <= 32) {
        gpos += 1
    }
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
    let lim: Int64 = 1000001
    let rad = Array<Int64>(lim, { _ => 0 })
    let has = Array<Bool>(lim, { _ => false })
    for (_ in 0..n) {
        let x = nextInt()
        let y = nextInt()
        rad[x] = y
        has[x] = true
    }
    let a = Array<Int64>(n, { _ => 0 })
    let b = Array<Int64>(n, { _ => 0 })
    let pre = Array<Int64>(lim, { _ => 0 })
    var m: Int64 = 0
    for (p in 0..lim) {
        pre[p] = m
        if (has[p]) {
            a[m] = p
            b[m] = rad[p]
            m += 1
        }
    }
    let s = Array<Int64>(n + 1, { _ => 0 })
    var best: Int64 = 0
    for (i in 0..n) {
        let left = a[i] - b[i]
        var lo: Int64 = 0
        if (left >= 0) {
            lo = pre[left]
        }
        s[i + 1] = s[lo] + 1
        if (s[i + 1] > best) {
            best = s[i + 1]
        }
    }
    println(n - best)
}
