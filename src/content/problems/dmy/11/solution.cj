import std.env.*
import std.convert.*
import std.collection.*

class MinHeap {
    var d = Array<Int64>(300000, { _ => 0 })
    var v = Array<Int64>(300000, { _ => 0 })
    var size: Int64 = 0
    func push(pd: Int64, pv: Int64) {
        var i = size
        size += 1
        while (i > 0) {
            let p = (i - 1) / 2
            if (d[p] <= pd) {
                break
            }
            d[i] = d[p]
            v[i] = v[p]
            i = p
        }
        d[i] = pd
        v[i] = pv
    }
    func pop(): (Int64, Int64) {
        let res = (d[0], v[0])
        size -= 1
        let lastD = d[size]
        let lastV = v[size]
        var i: Int64 = 0
        while (true) {
            let l = 2 * i + 1
            if (l >= size) {
                break
            }
            let r = l + 1
            var m = l
            if (r < size && d[r] < d[l]) {
                m = r
            }
            if (d[m] >= lastD) {
                break
            }
            d[i] = d[m]
            v[i] = v[m]
            i = m
        }
        d[i] = lastD
        v[i] = lastV
        return res
    }
}

func dijkstra(s: Int64, n: Int64, adj: Array<ArrayList<Int64>>, heap: MinHeap): Array<Int64> {
    var dist = Array<Int64>(n + 1, { _ => -1 })
    dist[s] = 0
    heap.size = 0
    heap.push(0, s)
    while (heap.size > 0) {
        let (d, u) = heap.pop()
        if (d != dist[u]) {
            continue
        }
        let edges = adj[u]
        var i: Int64 = 0
        while (i < edges.size) {
            let v = edges[i]
            let w = edges[i + 1]
            if (dist[v] < 0 || d + w < dist[v]) {
                dist[v] = d + w
                heap.push(dist[v], v)
            }
            i += 2
        }
    }
    return dist
}

main() {
    let reader = getStdIn()
    let nmk = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let n = nmk[0]
    let m = nmk[1]
    let k = nmk[2]
    let kk = k
    let nn = n
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    var adj = Array<ArrayList<Int64>>(nn + 1, { _ => ArrayList<Int64>() })
    for (_ in 0..m) {
        let uvw = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
        let u = uvw[0]
        let v = uvw[1]
        let w = uvw[2]
        adj[u].add(v)
        adj[u].add(w)
    }
    // 源点：0 号是点 1，1..k 是 a_i
    var srcs = Array<Int64>(kk + 1, { _ => 0 })
    srcs[0] = 1
    for (i in 0..kk) {
        srcs[i + 1] = a[i]
    }
    var dmat = Array<Array<Int64>>(kk + 1, { _ => Array<Int64>(kk + 1, { _ => 0 }) })
    var heap = MinHeap()
    for (s in 0..=kk) {
        let dist = dijkstra(srcs[s], nn, adj, heap)
        for (t in 0..=kk) {
            dmat[s][t] = dist[srcs[t]]
        }
    }
    // 状压 DP
    let full = 1 << (kk + 1)
    var dp = Array<Array<Int64>>(full, { _ => Array<Int64>(kk + 1, { _ => -1 }) })
    dp[1][0] = 0
    for (mask in 1..full) {
        for (i in 0..=kk) {
            if ((mask & (1 << i)) == 0) {
                continue
            }
            let cur = dp[mask][i]
            if (cur < 0) {
                continue
            }
            for (j in 0..=kk) {
                if ((mask & (1 << j)) != 0) {
                    continue
                }
                let dd = dmat[i][j]
                if (dd < 0) {
                    continue
                }
                let nm = mask | (1 << j)
                let nd = cur + dd
                if (dp[nm][j] < 0 || nd < dp[nm][j]) {
                    dp[nm][j] = nd
                }
            }
        }
    }
    var ans: Int64 = -1
    for (i in 0..=kk) {
        let cur = dp[full - 1][i]
        if (cur < 0) {
            continue
        }
        let back = dmat[i][0]
        if (back < 0) {
            continue
        }
        let nd = cur + back
        if (ans < 0 || nd < ans) {
            ans = nd
        }
    }
    println(ans)
}
