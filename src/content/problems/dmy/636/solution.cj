import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let deg = Array<Int64>(n + 1, { _ => 0 })
    let us = Array<Int64>(n, { _ => 0 })
    let vs = Array<Int64>(n, { _ => 0 })
    for (i in 0..(n - 1)) {
        let e = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        us[i] = e[0]
        vs[i] = e[1]
        deg[e[0]] += 1
        deg[e[1]] += 1
    }
    var ans: Int64 = 0
    for (i in 1..=n) {
        ans += deg[i] * (deg[i] - 1) / 2
    }
    for (i in 0..(n - 1)) {
        let u = us[i]
        let v = vs[i]
        ans -= (deg[u] - 1) + (deg[v] - 1)
        deg[u] -= 1
        deg[v] -= 1
        println(ans)
    }
}
