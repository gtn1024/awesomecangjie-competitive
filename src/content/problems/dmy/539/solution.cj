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

func diff(a: Int64, b: Int64): Int64 {
    if (a >= b) {
        return a - b
    }
    return b - a
}

func solve() {
    let n = nextInt()
    let lf = Array<Int64>(n, { _ => 0 })
    let rt = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) {
        lf[i] = nextInt()
        rt[i] = nextInt()
    }
    let m = 2 * (n - 1)
    let head = Array<Int64>(n, { _ => -1 })
    let to = Array<Int64>(m, { _ => 0 })
    let nxt = Array<Int64>(m, { _ => 0 })
    var ec: Int64 = 0
    for (_ in 0..(n - 1)) {
        let u = nextInt() - 1
        let v = nextInt() - 1
        to[ec] = v
        nxt[ec] = head[u]
        head[u] = ec
        ec += 1
        to[ec] = u
        nxt[ec] = head[v]
        head[v] = ec
        ec += 1
    }
    let order = Array<Int64>(n, { _ => 0 })
    let par = Array<Int64>(n, { _ => -1 })
    order[0] = 0
    var qh: Int64 = 0
    var qt: Int64 = 1
    while (qh < qt) {
        let u = order[qh]
        qh += 1
        var e = head[u]
        while (e != -1) {
            let v = to[e]
            if (v != par[u]) {
                par[v] = u
                order[qt] = v
                qt += 1
            }
            e = nxt[e]
        }
    }
    let d0 = Array<Int64>(n, { _ => 0 })
    let d1 = Array<Int64>(n, { _ => 0 })
    var i = n - 1
    while (i >= 0) {
        let u = order[i]
        var s0: Int64 = 0
        var s1: Int64 = 0
        var e = head[u]
        while (e != -1) {
            let v = to[e]
            if (v != par[u]) {
                let a0 = d0[v] + diff(lf[u], lf[v])
                let a1 = d1[v] + diff(lf[u], rt[v])
                if (a0 > a1) {
                    s0 += a0
                } else {
                    s0 += a1
                }
                let b0 = d0[v] + diff(rt[u], lf[v])
                let b1 = d1[v] + diff(rt[u], rt[v])
                if (b0 > b1) {
                    s1 += b0
                } else {
                    s1 += b1
                }
            }
            e = nxt[e]
        }
        d0[u] = s0
        d1[u] = s1
        i -= 1
    }
    if (d0[0] > d1[0]) {
        println(d0[0])
    } else {
        println(d1[0])
    }
}

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    let t = nextInt()
    for (_ in 0..t) {
        solve()
    }
}
