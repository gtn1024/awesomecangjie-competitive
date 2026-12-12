import std.convert.*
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

var gs = Array<Int64>(0, { _ => 0 })
var gmn = Array<Int64>(0, { _ => 0 })
var gINF: Int64 = 0
var gLo: Int64 = 0
var gHi: Int64 = 0
var gTh: Int64 = 0
var gBest: Int64 = 0

func extract(node: Int64, l: Int64, r: Int64): Unit {
    if (r < gLo || l > gHi || gmn[node] >= gTh) {
        return
    }
    if (l == r) {
        if (gs[l] > gBest) {
            gBest = gs[l]
        }
        gmn[node] = gINF
        return
    }
    let mid = (l + r) / 2
    extract(node * 2, l, mid)
    extract(node * 2 + 1, mid + 1, r)
    let lv = gmn[node * 2]
    let rv = gmn[node * 2 + 1]
    gmn[node] = if (lv < rv) { lv } else { rv }
}

func build(node: Int64, l: Int64, r: Int64): Unit {
    if (l == r) {
        gmn[node] = gs[l]
        return
    }
    let mid = (l + r) / 2
    build(node * 2, l, mid)
    build(node * 2 + 1, mid + 1, r)
    let lv = gmn[node * 2]
    let rv = gmn[node * 2 + 1]
    gmn[node] = if (lv < rv) { lv } else { rv }
}

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    let n = nextInt()
    gINF = n + 5
    var a = Array<Int64>(n + 1, { _ => 0 })
    for (i in 1..=n) {
        a[i] = nextInt()
    }
    let nn = n
    gs = Array<Int64>(nn + 1, { _ => 0 })
    gmn = Array<Int64>(4 * nn + 10, { _ => 0 })
    var last = Array<Int64>(nn + 2, { _ => 0 })
    for (k in 1..=n) {
        let v = a[k]
        gs[k] = last[v]
        last[v] = k
    }
    if (n >= 1) {
        build(1, 1, nn)
        var M: Int64 = 0
        var ans: Int64 = 0
        for (p in 1..=n) {
            gLo = gs[p] + 1
            gHi = p - 1
            gTh = gs[p]
            gBest = 0
            if (gLo <= gHi) {
                extract(1, 1, nn)
            }
            if (gBest > M) {
                M = gBest
            }
            ans += p - M
        }
        println(ans)
    }
}
