import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let m = n - 1
    var head = Array<Int64>(n + 1, { _ => -1 })
    let to = Array<Int64>(2 * m, { _ => 0 })
    let nxt = Array<Int64>(2 * m, { _ => 0 })
    var ec: Int64 = 0
    var ei: Int64 = 0
    while (ei < m) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let u = line[0]
        let v = line[1]
        to[ec] = v
        nxt[ec] = head[u]
        head[u] = ec
        ec += 1
        to[ec] = u
        nxt[ec] = head[v]
        head[v] = ec
        ec += 1
        ei += 1
    }
    var order = Array<Int64>(n, { _ => 0 })
    var parent = Array<Int64>(n + 1, { _ => 0 })
    let q = Array<Int64>(n, { _ => 0 })
    var qh: Int64 = 0
    var qt: Int64 = 0
    q[qt] = 1
    qt += 1
    parent[1] = -1
    var oc: Int64 = 0
    while (qh < qt) {
        let u = q[qh]
        qh += 1
        order[oc] = u
        oc += 1
        var e = head[u]
        while (e != -1) {
            let v = to[e]
            if (v != parent[u]) {
                parent[v] = u
                q[qt] = v
                qt += 1
            }
            e = nxt[e]
        }
    }
    var sz = Array<Int64>(n + 1, { _ => 1 })
    var sumDist: Int64 = 0
    var idx: Int64 = n - 1
    while (idx >= 1) {
        let u = order[idx]
        let s = sz[u]
        sumDist += s * (n - s)
        sz[parent[u]] += s
        idx -= 1
    }
    let pairs = n * (n - 1) / 2
    let ans = pairs * (n - 1) - sumDist
    println(ans)
}
