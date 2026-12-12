import std.env.*
import std.convert.*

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
    let w = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) {
        w[i] = nextInt()
    }
    let m = 2 * (n - 1)
    let head = Array<Int64>(n, { _ => -1 })
    let to = Array<Int64>(m, { _ => 0 })
    let nxt = Array<Int64>(m, { _ => 0 })
    let cst = Array<Int64>(m, { _ => 0 })
    var ec: Int64 = 0
    for (i in 0..(n - 1)) {
        let u = nextInt() - 1
        let v = nextInt() - 1
        let c = nextInt()
        for (k in 0..2) {
            let a = if (k == 0) { u } else { v }
            let b = if (k == 0) { v } else { u }
            to[ec] = b
            cst[ec] = c
            nxt[ec] = head[a]
            head[a] = ec
            ec += 1
        }
    }
    let par = Array<Int64>(n, { _ => -1 })
    let order = Array<Int64>(n, { _ => 0 })
    var cnt: Int64 = 0
    par[0] = -2
    order[0] = 0
    cnt = 1
    var qi: Int64 = 0
    while (qi < cnt) {
        let v = order[qi]
        qi += 1
        var e = head[v]
        while (e != -1) {
            let u = to[e]
            if (u != par[v]) {
                par[u] = v
                order[cnt] = u
                cnt += 1
            }
            e = nxt[e]
        }
    }
    let down = Array<Int64>(n, { _ => 0 })
    var ans: Int64 = 0
    var idx: Int64 = cnt - 1
    while (idx >= 0) {
        let v = order[idx]
        var t1: Int64 = 0
        var t2: Int64 = 0
        var e = head[v]
        while (e != -1) {
            let u = to[e]
            if (u != par[v]) {
                let x = down[u] - cst[e]
                if (x > t1) {
                    t2 = t1
                    t1 = x
                } else if (x > t2) {
                    t2 = x
                }
            }
            e = nxt[e]
        }
        down[v] = w[v] + t1
        let cand = w[v] + t1 + t2
        if (cand > ans) { ans = cand }
        idx -= 1
    }
    println(ans)
}
