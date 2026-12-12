import std.env.*
import std.convert.*
import std.collection.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let h = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let adj = Array<ArrayList<Int64>>(n + 1, { _ => ArrayList<Int64>() })
    for (_ in 1..n) {
        let e = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let u = e[0]
        let v = e[1]
        adj[u].add(v)
        adj[v].add(u)
    }
    // 迭代 DFS 得到先序序列（避免递归爆栈）
    let parent = Array<Int64>(n + 1, { _ => 0 })
    let order = ArrayList<Int64>()
    let stack = ArrayList<Int64>()
    stack.add(1)
    while (stack.size > 0) {
        let u = stack.remove(at: stack.size - 1)
        order.add(u)
        for (v in adj[u]) {
            if (v != parent[u]) {
                parent[v] = u
                stack.add(v)
            }
        }
    }
    // 逆先序即合法的后序处理顺序：g[u] 存 max(儿子最终高度 + 1)
    let g = Array<Int64>(n + 1, { _ => 0 })
    var ans: Int64 = 0
    var i = order.size - 1
    while (i >= 0) {
        let u = order[i]
        var fu = h[u - 1]
        if (g[u] > fu) {
            fu = g[u]
        }
        ans += fu - h[u - 1]
        if (u != 1) {
            let p = parent[u]
            let t = fu + 1
            if (t > g[p]) {
                g[p] = t
            }
        }
        i -= 1
    }
    println(ans)
}
