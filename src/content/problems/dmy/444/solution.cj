import std.env.*
import std.convert.*
import std.collection.*

class DSU {
    var fa: Array<Int64>
    init(n: Int64) {
        fa = Array<Int64>(n, { i => i })
    }
    func find(x: Int64): Int64 {
        var r = x
        while (fa[r] != r) {
            r = fa[r]
        }
        var y = x
        while (fa[y] != y) {
            let t = fa[y]
            fa[y] = r
            y = t
        }
        return r
    }
    func union(a: Int64, b: Int64): Unit {
        let ra = find(a)
        let rb = find(b)
        if (ra != rb) {
            fa[ra] = rb
        }
    }
}

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let h = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let w = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    let adj = Array<ArrayList<Int64>>(n, { _ => ArrayList<Int64>() })
    for (_ in 0..(n - 1)) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let u = Int64.parse(line[0]) - 1
        let v = Int64.parse(line[1]) - 1
        adj[u].add(v)
        adj[v].add(u)
    }

    // 高度是 1..n 的排列，pos[x] 为高度 x 的塔
    let pos = Array<Int64>(n + 1, { _ => 0 })
    for (i in 0..n) {
        pos[h[i]] = i
    }

    // 按高度升序用并查集构建笛卡尔树：父塔高于子塔
    let parent = Array<Int64>(n, { _ => -1 })
    let proc = Array<Bool>(n, { _ => false })
    let dsu = DSU(n)
    for (hv in 1..=n) {
        let u = pos[hv]
        for (v in adj[u]) {
            if (proc[v]) {
                let r = dsu.find(v)
                if (r != u && parent[r] == -1) {
                    parent[r] = u
                }
                dsu.union(r, u)
            }
        }
        proc[u] = true
    }

    // f[x] = 笛卡尔树根到 x 的路径价值和，按高度降序（父先于子）
    let f = Array<Int64>(n, { _ => 0 })
    var hv = n
    while (hv >= 1) {
        let u = pos[hv]
        let p = parent[u]
        if (p >= 0) {
            f[u] = f[p] + w[u]
        } else {
            f[u] = w[u]
        }
        hv -= 1
    }

    // g[x] = x 子树内最大的 f，按高度升序（子先于父）
    let g = Array<Int64>(n, { i => f[i] })
    var hv2: Int64 = 1
    while (hv2 <= n) {
        let u = pos[hv2]
        let p = parent[u]
        if (p >= 0 && g[u] > g[p]) {
            g[p] = g[u]
        }
        hv2 += 1
    }

    // 对每个节点 u 作为 LCA：候选分支为 u 自身与每个儿子子树，取其中最大两个
    let best1 = Array<Int64>(n, { i => f[i] })
    let best2 = Array<Int64>(n, { _ => 0 })
    for (u in 0..n) {
        let p = parent[u]
        if (p >= 0) {
            let gu = g[u]
            if (gu > best1[p]) {
                best2[p] = best1[p]
                best1[p] = gu
            } else if (gu > best2[p]) {
                best2[p] = gu
            }
        }
    }

    var ans: Int64 = 0
    for (u in 0..n) {
        if (best2[u] > 0) {
            let cur = best1[u] + best2[u] - f[u]
            if (cur > ans) {
                ans = cur
            }
        }
    }
    println(ans)
}
