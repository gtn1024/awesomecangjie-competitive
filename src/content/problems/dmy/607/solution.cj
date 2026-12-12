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

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    let n = nextInt()
    let a = Array<Int64>(n, { _ => 0 })
    let b = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) {
        a[i] = nextInt()
        b[i] = nextInt()
    }
    let idx = Array<Int64>(n, { i => i })
    sort(idx, by: { x: Int64, y: Int64 =>
        if (b[x] < b[y]) {
            Ordering.LT
        } else if (b[x] > b[y]) {
            Ordering.GT
        } else {
            Ordering.EQ
        }
    })
    var t: Int64 = 0
    var ok = true
    for (i in 0..n) {
        let k = idx[i]
        t += a[k]
        if (t > b[k]) {
            ok = false
        }
    }
    println(if (ok) { "Yes" } else { "No" })
}
