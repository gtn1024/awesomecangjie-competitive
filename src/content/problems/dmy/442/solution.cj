import std.env.*
import std.convert.*
import std.collection.*

main() {
    let reader = getStdIn()
    let line0 = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = line0[0]
    let m = line0[1]

    let adj = Array<ArrayList<Int64>>(n + 1, { _ => ArrayList<Int64>() })
    for (_ in 0..m) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let u = Int64.parse(line[0])
        let v = Int64.parse(line[1])
        adj[u].add(v)
        adj[v].add(u)
    }

    var p = Array<Int64>(n + 1, { _ => 0 })
    var vis = Array<Bool>(n + 1, { _ => false })
    var comps: Int64 = 0
    var st = Array<Int64>(n + 1, { _ => 0 })
    var top: Int64 = 0

    for (s in 1..=n) {
        if (vis[s]) {
            continue
        }
        comps += 1
        let y = adj[s].get(0).getOrThrow()
        p[s] = y
        vis[s] = true
        st[0] = s
        top = 1
        while (top > 0) {
            top -= 1
            let u = st[top]
            for (w in adj[u]) {
                if (!vis[w]) {
                    vis[w] = true
                    p[w] = u
                    st[top] = w
                    top += 1
                }
            }
        }
    }

    println(2 * comps)
    for (i in 1..=n) {
        print(p[i])
        if (i < n) {
            print(" ")
        }
    }
    println()
}
