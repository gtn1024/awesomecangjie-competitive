import std.env.*
import std.convert.*
import std.collection.*

main() {
    let reader = getStdIn()
    let nq = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let nn = nq[0]
    let q = nq[1]

    let av = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let a = Array<Int64>(nn + 1, { _ => 0 })
    for (i in 1..(nn + 1)) {
        a[i] = av[i - 1]
    }

    let adj = Array<ArrayList<Int64>>(nn + 1, { _ => ArrayList<Int64>() })
    for (i in 1..nn) {
        let uv = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let u = uv[0]
        let v = uv[1]
        adj[u].add(v)
        adj[v].add(u)
    }

    // root the tree at 1: parent, depth, children, preorder list
    let parent = Array<Int64>(nn + 1, { _ => 0 })
    let depth = Array<Int64>(nn + 1, { _ => 0 })
    let children = Array<ArrayList<Int64>>(nn + 1, { _ => ArrayList<Int64>() })
    let order = Array<Int64>(nn + 1, { _ => 0 })
    var cnt = 0
    let st = Array<Int64>(nn + 1, { _ => 0 })
    var stp = 0
    st[stp] = 1
    stp += 1
    while (stp > 0) {
        stp -= 1
        let u = st[stp]
        order[cnt] = u
        cnt += 1
        for (v in adj[u]) {
            if (v != parent[u]) {
                parent[v] = u
                depth[v] = depth[u] + 1
                children[u].add(v)
                st[stp] = v
                stp += 1
            }
        }
    }

    // binary lifting: up[k][u] = 2^k-th ancestor, mx/mn[k][u] = max/min weight on chain u..up[k][u]
    let LOG = 18
    let up = Array<Array<Int64>>(LOG, { _ => Array<Int64>(nn + 1, { _ => 0 }) })
    let mx = Array<Array<Int64>>(LOG, { _ => Array<Int64>(nn + 1, { _ => 0 }) })
    let mn = Array<Array<Int64>>(LOG, { _ => Array<Int64>(nn + 1, { _ => 0 }) })
    for (u in 2..(nn + 1)) {
        let p = parent[u]
        up[0][u] = p
        mx[0][u] = if (a[u] > a[p]) { a[u] } else { a[p] }
        mn[0][u] = if (a[u] < a[p]) { a[u] } else { a[p] }
    }
    for (k in 1..LOG) {
        for (u in 1..(nn + 1)) {
            let mid = up[k - 1][u]
            up[k][u] = up[k - 1][mid]
            let mxu = mx[k - 1][u]
            let mxm = mx[k - 1][mid]
            mx[k][u] = if (mxu > mxm) { mxu } else { mxm }
            let mnu = mn[k - 1][u]
            let mnm = mn[k - 1][mid]
            mn[k][u] = if (mnu < mnm) { mnu } else { mnm }
        }
    }

    let top = Array<Int64>(nn + 1, { _ => 0 })
    let m = Array<Int64>(nn + 1, { _ => 0 })
    for (qi in 0..q) {
        let w = Int64.parse(reader.readln().getOrThrow())

        // top[u] = highest ancestor reachable from u with chain width <= w
        for (u in 1..(nn + 1)) {
            var cur = u
            var lo = a[u]
            var hi = a[u]
            var k = LOG - 1
            while (k >= 0) {
                let v = up[k][cur]
                if (v != 0) {
                    let mni = mn[k][cur]
                    let nlo = if (mni < lo) { mni } else { lo }
                    let mxi = mx[k][cur]
                    let nhi = if (mxi > hi) { mxi } else { hi }
                    if (nhi - nlo <= w) {
                        cur = v
                        lo = nlo
                        hi = nhi
                    }
                }
                k -= 1
            }
            top[u] = cur
        }

        // greedy bottom-up: node u starts a new line iff no line from its subtree reaches u
        var ans: Int64 = 0
        var i = cnt - 1
        while (i >= 0) {
            let u = order[i]
            var mm: Int64 = 1000000000000
            for (c in children[u]) {
                if (m[c] < mm) {
                    mm = m[c]
                }
            }
            if (mm > depth[u]) {
                ans += 1
                m[u] = depth[top[u]]
            } else {
                m[u] = mm
            }
            i -= 1
        }
        println(ans)
    }
}
