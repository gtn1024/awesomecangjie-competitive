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

func mx(a: Int64, b: Int64): Int64 {
    if (a > b) { a } else { b }
}

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    let n = nextInt()
    let m = n - 1
    let NEG: Int64 = -4611686018427387904

    let head = Array<Int64>(n + 1, { _ => -1 })
    let to = Array<Int64>(2 * m, { _ => 0 })
    let nxt = Array<Int64>(2 * m, { _ => 0 })
    let wt = Array<Int64>(2 * m, { _ => 0 })

    var ec: Int64 = 0
    for (_ in 0..m) {
        let a = nextInt()
        let b = nextInt()
        let c = nextInt()
        to[ec] = b
        wt[ec] = c
        nxt[ec] = head[a]
        head[a] = ec
        ec += 1
        to[ec] = a
        wt[ec] = c
        nxt[ec] = head[b]
        head[b] = ec
        ec += 1
    }

    let d = Array<Int64>(n + 1, { _ => 0 })
    for (i in 1..=n) {
        d[i] = nextInt()
    }

    let par = Array<Int64>(n + 1, { _ => 0 })
    let order = Array<Int64>(n, { _ => 0 })
    var cnt: Int64 = 1
    order[0] = 1
    par[1] = 0
    var qi: Int64 = 0
    while (qi < cnt) {
        let u = order[qi]
        qi += 1
        var e = head[u]
        while (e != -1) {
            let v = to[e]
            if (v != par[u]) {
                par[v] = u
                order[cnt] = v
                cnt += 1
            }
            e = nxt[e]
        }
    }

    let f = Array<Int64>(n + 1, { _ => 0 })
    let b1 = Array<Int64>(n + 1, { _ => NEG })
    let b2 = Array<Int64>(n + 1, { _ => NEG })
    let b1id = Array<Int64>(n + 1, { _ => 0 })

    var i = n - 1
    while (i >= 0) {
        let u = order[i]
        var best: Int64 = NEG
        var sec: Int64 = NEG
        var bid: Int64 = 0
        var e = head[u]
        while (e != -1) {
            let v = to[e]
            if (par[v] == u) {
                let val = f[v] + wt[e]
                if (val > best) {
                    sec = best
                    best = val
                    bid = v
                } else if (val > sec) {
                    sec = val
                }
            }
            e = nxt[e]
        }
        b1[u] = best
        b2[u] = sec
        b1id[u] = bid
        f[u] = mx(d[u], best)
        i -= 1
    }

    let g = Array<Int64>(n + 1, { _ => NEG })
    var j: Int64 = 0
    while (j < n) {
        let u = order[j]
        let base = mx(g[u], d[u])
        var e = head[u]
        while (e != -1) {
            let v = to[e]
            if (par[v] == u) {
                let other = if (b1id[u] == v) { b2[u] } else { b1[u] }
                g[v] = wt[e] + mx(base, other)
            }
            e = nxt[e]
        }
        j += 1
    }

    for (u in 1..=n) {
        println(mx(g[u], b1[u]))
    }
}
