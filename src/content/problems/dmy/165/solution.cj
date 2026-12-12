import std.env.*
import std.convert.*

// 从 start 出发 BFS，dist[v] = 达到 v 的最小操作次数（-1 表示不可达）
func bfs(start: Int64, b: Int64, c: Int64, p: Int64, dist: Array<Int64>): Unit {
    let q = Array<Int64>(p, { _ => 0 })
    var head: Int64 = 0
    var tail: Int64 = 1
    q[0] = start
    dist[start] = 0
    while (head < tail) {
        let u = q[head]
        head += 1
        let du = dist[u] + 1
        var v = (u + b) % p
        if (dist[v] == -1) {
            dist[v] = du
            q[tail] = v
            tail += 1
        }
        v = (u * c) % p
        if (dist[v] == -1) {
            dist[v] = du
            q[tail] = v
            tail += 1
        }
    }
}

main() {
    let reader = getStdIn()
    let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let a = parts[0]
    let d = parts[1]
    let b = parts[2]
    let c = parts[3]
    let p = parts[4]
    let mod: Int64 = 998244353

    let p2 = Array<Int64>(p + 1, { _ => 0 })
    p2[0] = 1
    var i: Int64 = 1
    while (i <= p) {
        p2[i] = (p2[i - 1] * 2) % mod
        i += 1
    }

    let distA = Array<Int64>(p, { _ => -1 })
    let distD = Array<Int64>(p, { _ => -1 })
    bfs(a, b, c, p, distA)
    bfs(d, b, c, p, distD)

    // 实际代价 2^da + 2^db 严格随 (min, max) 字典序增大而增大，据此比较取最优
    var bx: Int64 = -1
    var by: Int64 = -1
    var v: Int64 = 0
    while (v < p) {
        let x = distA[v]
        let y = distD[v]
        if (x >= 0 && y >= 0) {
            var sx = x
            var sy = y
            if (sx > sy) {
                let t = sx
                sx = sy
                sy = t
            }
            if (bx == -1 || sy < by || (sy == by && sx < bx)) {
                bx = sx
                by = sy
            }
        }
        v += 1
    }
    if (bx == -1) {
        println("-1")
    } else {
        println(((p2[bx] + p2[by] - 2) % mod).toString())
    }
}
