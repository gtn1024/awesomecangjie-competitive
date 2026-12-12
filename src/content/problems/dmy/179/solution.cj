import std.convert.*
import std.collection.*
import std.env.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let n = Int64.parse(first[0])
    let P = Int64.parse(first[1])

    let d = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    let adj = Array<ArrayList<Int64>>(n, { _ => ArrayList<Int64>() })
    for (_ in 0..(n - 1)) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let u = Int64.parse(line[0]) - 1
        let v = Int64.parse(line[1]) - 1
        adj[u].add(v)
        adj[v].add(u)
    }

    // 后序遍历顺序：先子后父
    let parent = Array<Int64>(n, { _ => -1 })
    let order = ArrayList<Int64>()
    let st = Array<Int64>(n, { _ => 0 })
    var top: Int64 = 0
    st[top] = 0
    top += 1
    while (top > 0) {
        top -= 1
        let u = st[top]
        order.add(u)
        for (v in adj[u]) {
            if (v != parent[u]) {
                parent[v] = u
                st[top] = v
                top += 1
            }
        }
    }
    let m = order.size
    let post = Array<Int64>(m, { i => order[m - 1 - i] })

    // f/g/h[u][x]：u 取值为 x 时，子树内合法方案数 / 权和 / 权和平方和（对 P 取模）
    let f = Array<Array<Int64>>(n, { _ => Array<Int64>(n + 1, { _ => 0 }) })
    let g = Array<Array<Int64>>(n, { _ => Array<Int64>(n + 1, { _ => 0 }) })
    let h = Array<Array<Int64>>(n, { _ => Array<Int64>(n + 1, { _ => 0 }) })

    var ans: Int64 = 0
    for (i in 0..m) {
        let u = post[i]
        for (x in 1..=n) {
            var cnt: Int64 = 1
            var sm: Int64 = x % P
            var sq: Int64 = (x % P) * (x % P) % P
            for (v in adj[u]) {
                if (v == parent[u]) {
                    continue
                }
                let dd = d[u] + d[v]
                var lo = x - dd
                if (lo < 1) {
                    lo = 1
                }
                var hi = x + dd
                if (hi > n) {
                    hi = n
                }
                let c = (f[v][hi] - f[v][lo - 1] + P) % P
                let s = (g[v][hi] - g[v][lo - 1] + P) % P
                let q = (h[v][hi] - h[v][lo - 1] + P) % P
                let nc = cnt * c % P
                let ns = (sm * c + cnt * s) % P
                let nq = (sq * c + (2 * sm % P) * s + cnt * q) % P
                cnt = nc
                sm = ns
                sq = nq
            }
            f[u][x] = cnt
            g[u][x] = sm
            h[u][x] = sq
            if (u == 0) {
                ans = (ans + sq) % P
            }
        }
        // 原地转前缀和，供父节点区间查询
        for (t in 1..=n) {
            f[u][t] = (f[u][t] + f[u][t - 1]) % P
            g[u][t] = (g[u][t] + g[u][t - 1]) % P
            h[u][t] = (h[u][t] + h[u][t - 1]) % P
        }
    }

    println(ans)
}
