import std.env.*

var gdata = Array<Byte>(0, { _ => 0 })
var gpos: Int64 = 0
var glen: Int64 = 0

func nextInt(): Int64 {
    while (gpos < glen) {
        if (Int64(gdata[gpos]) > 32) {
            break
        }
        gpos += 1
    }
    var x: Int64 = 0
    while (gpos < glen) {
        let b = Int64(gdata[gpos])
        if (b <= 32) {
            break
        }
        x = x * 10 + b - 48
        gpos += 1
    }
    return x
}

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    glen = gdata.size
    let n = nextInt()
    let m = nextInt()

    // 读边，统计度数
    var eu = Array<UInt32>(m, { _ => UInt32(0) })
    var ev = Array<UInt32>(m, { _ => UInt32(0) })
    var deg = Array<UInt32>(n + 1, { _ => UInt32(0) })
    var i: Int64 = 0
    while (i < m) {
        let a = nextInt() - 1
        let b = nextInt() - 1
        eu[i] = UInt32(a)
        ev[i] = UInt32(b)
        deg[a + 1] += UInt32(1)
        deg[b + 1] += UInt32(1)
        i += 1
    }
    // deg 原地转前缀和，成为 CSR 的块起点数组
    var v: Int64 = 1
    while (v <= n) {
        deg[v] += deg[v - 1]
        v += 1
    }
    var cur = Array<UInt32>(n + 1, { _ => UInt32(0) })
    v = 0
    while (v <= n) {
        cur[v] = deg[v]
        v += 1
    }
    // 建 CSR 邻接表
    var adj = Array<UInt32>(2 * m, { _ => UInt32(0) })
    i = 0
    while (i < m) {
        let a = Int64(eu[i])
        let b = Int64(ev[i])
        adj[Int64(cur[a])] = UInt32(b)
        cur[a] += UInt32(1)
        adj[Int64(cur[b])] = UInt32(a)
        cur[b] += UInt32(1)
        i += 1
    }
    eu = Array<UInt32>(0, { _ => UInt32(0) })
    ev = Array<UInt32>(0, { _ => UInt32(0) })
    cur = Array<UInt32>(0, { _ => UInt32(0) })
    gdata = Array<Byte>(0, { _ => 0 })
    glen = 0

    // 未访问的第 0 层站点集合 S，用带哨兵 n 的双向链表维护
    let sent = n
    var nxt = Array<UInt32>(n + 1, { _ => UInt32(0) })
    var prv = Array<UInt32>(n + 1, { _ => UInt32(0) })
    v = 0
    while (v < n) {
        nxt[v] = UInt32(v + 1)
        v += 1
    }
    prv[0] = UInt32(n)
    v = 1
    while (v < n) {
        prv[v] = UInt32(v - 1)
        v += 1
    }
    nxt[sent] = UInt32(sent)
    prv[sent] = UInt32(n - 1)
    // 起点 1 号站点的第 0 层状态初始距离为 0，先从 S 中摘掉
    let p0 = Int64(prv[0])
    let n0 = Int64(nxt[0])
    nxt[p0] = UInt32(n0)
    prv[n0] = UInt32(p0)

    let target = n - 1
    // vis[2u+t] = 状态 (u,t) 的距离 + 1，0 表示未访问
    var vis = Array<UInt32>(2 * n, { _ => UInt32(0) })
    var q = Array<UInt32>(2 * n + 1, { _ => UInt32(0) })
    var mark = Array<UInt32>(n, { _ => UInt32(0) })
    var stamp: UInt32 = 0
    vis[0] = UInt32(1)
    var qh: Int64 = 0
    var qt: Int64 = 1
    var ans: Int64 = -1
    while (qh < qt) {
        let s = Int64(q[qh])
        qh += 1
        let u = s >> 1
        if (u == target) {
            ans = Int64(vis[s]) - 1
            qh = qt
        } else if (s % 2 == 0) {
            // 状态 (u,0)：沿已有线路走到 (v,1)
            let nd = vis[s] + UInt32(1)
            var p = Int64(deg[u])
            let pe = Int64(deg[u + 1])
            while (p < pe) {
                let ns = Int64(adj[p]) * 2 + 1
                if (vis[ns] == UInt32(0)) {
                    vis[ns] = nd
                    q[qt] = UInt32(ns)
                    qt += 1
                }
                p += 1
            }
        } else {
            // 状态 (u,1)：走到所有与 u 没有线路且不是 u 的站点，取到其第 0 层状态
            stamp += UInt32(1)
            mark[u] = stamp
            var p = Int64(deg[u])
            let pe = Int64(deg[u + 1])
            while (p < pe) {
                mark[Int64(adj[p])] = stamp
                p += 1
            }
            let nd = vis[s] + UInt32(1)
            var x = Int64(nxt[sent])
            while (x != sent) {
                let y = Int64(nxt[x])
                if (mark[x] != stamp) {
                    let px = Int64(prv[x])
                    nxt[px] = UInt32(y)
                    prv[y] = UInt32(px)
                    vis[x * 2] = nd
                    q[qt] = UInt32(x * 2)
                    qt += 1
                }
                x = y
            }
        }
    }
    println(ans)
}
