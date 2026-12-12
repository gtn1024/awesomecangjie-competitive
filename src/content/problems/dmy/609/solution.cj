import std.env.*
import std.collection.*
import std.convert.*
import std.sort.*

var h: Int64 = 0
var aMax: Int64 = 0
var pre = Array<Int64>(1, { _ => 0 })

func check(k: Int64): Bool {
    let t = if (k < Int64(pre.size - 1)) { k } else { Int64(pre.size - 1) }
    return k * aMax + pre[t] >= h
}

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    h = first[1]
    let a = Array<Int64>(n, { _ => 0 })
    let b = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        a[i] = line[0]
        b[i] = line[1]
    }
    for (i in 0..n) {
        if (a[i] > aMax) {
            aMax = a[i]
        }
    }
    var d = ArrayList<Int64>()
    for (i in 0..n) {
        if (b[i] > aMax) {
            d.add(b[i] - aMax)
        }
    }
    let da = d.toArray()
    sort(da, descending: true)
    pre = Array<Int64>(da.size + 1, { _ => 0 })
    for (i in 0..da.size) {
        pre[i + 1] = pre[i] + da[i]
    }
    var lo: Int64 = 1
    var hi: Int64 = h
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
