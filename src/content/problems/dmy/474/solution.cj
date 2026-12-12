import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let cs = reader.readln().getOrThrow().toArray()
    let m = n - 1
    let eu = Array<Int64>(m, { _ => 0 })
    let ev = Array<Int64>(m, { _ => 0 })
    let deg = Array<Int64>(n + 2, { _ => 0 })
    var i: Int64 = 0
    while (i < m) {
        let e = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let a = e[0]
        let b = e[1]
        eu[i] = a
        ev[i] = b
        deg[a] += 1
        deg[b] += 1
        i += 1
    }
    let start = Array<Int64>(n + 2, { _ => 0 })
    var v: Int64 = 2
    while (v <= n + 1) {
        start[v] = start[v - 1] + deg[v - 1]
        v += 1
    }
    let adj = Array<Int64>(2 * m, { _ => 0 })
    let pos = Array<Int64>(n + 2, { _ => 0 })
    var w: Int64 = 0
    while (w <= n + 1) {
        pos[w] = start[w]
        w += 1
    }
    i = 0
    while (i < m) {
        let a = eu[i]
        let b = ev[i]
        adj[pos[a]] = b
        pos[a] += 1
        adj[pos[b]] = a
        pos[b] += 1
        i += 1
    }
    let parent = Array<Int64>(n + 1, { _ => 0 })
    let order = Array<Int64>(n + 1, { _ => 0 })
    var qh: Int64 = 0
    var qt: Int64 = 1
    order[0] = 1
    while (qh < qt) {
        let cx = order[qh]
        qh += 1
        let pe = parent[cx]
        let ee = start[cx + 1]
        var e = start[cx]
        while (e < ee) {
            let y = adj[e]
            if (y != pe) {
                parent[y] = cx
                order[qt] = y
                qt += 1
            }
            e += 1
        }
    }
    let g = Array<Int64>(n + 1, { _ => 0 })
    var esame: Int64 = 0
    i = 0
    while (i < m) {
        let a = eu[i]
        let b = ev[i]
        if (cs[a - 1] == cs[b - 1]) {
            esame += 1
            g[a] -= 1
            g[b] -= 1
        } else {
            g[a] += 1
            g[b] += 1
        }
        i += 1
    }
    let INF: Int64 = 4000000000000
    let b1 = Array<Int64>(n + 1, { _ => INF })
    let b2 = Array<Int64>(n + 1, { _ => INF })
    let dp = Array<Int64>(n + 1, { _ => 0 })
    var best: Int64 = 0
    var idx = n - 1
    while (idx >= 0) {
        let cx = order[idx]
        let s1 = b1[cx]
        var add: Int64 = 0
        if (s1 < 0) {
            add = s1
        }
        dp[cx] = g[cx] + add
        if (dp[cx] < best) {
            best = dp[cx]
        }
        if (b2[cx] < INF) {
            let cand = g[cx] + b1[cx] + b2[cx]
            if (cand < best) {
                best = cand
            }
        }
        let pe = parent[cx]
        if (pe != 0) {
            var t: Int64 = 1
            if (cs[pe - 1] == cs[cx - 1]) {
                t = -1
            }
            let val = dp[cx] - 2 * t
            if (val < b1[pe]) {
                b2[pe] = b1[pe]
                b1[pe] = val
            } else if (val < b2[pe]) {
                b2[pe] = val
            }
        }
        idx -= 1
    }
    println(n - (esame + best))
}
