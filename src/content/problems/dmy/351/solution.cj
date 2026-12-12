import std.env.*
import std.convert.*
import std.collection.*

let INF: Int64 = 1_000_000_000

// 在图 (head/to/nxt) 上从 src 出发 BFS，返回到每个点的最短路
func bfs(n: Int64, head: Array<Int64>, to: Array<Int64>, nxt: Array<Int64>, src: Int64): Array<Int64> {
    let dist = Array<Int64>(n + 1, { _ => INF })
    dist[src] = 0
    let queue = ArrayList<Int64>()
    queue.add(src)
    var qi: Int64 = 0
    while (qi < queue.size) {
        let u = queue[qi]
        qi += 1
        var e = head[u]
        while (e != 0) {
            let v = to[e]
            if (dist[v] == INF) {
                dist[v] = dist[u] + 1
                queue.add(v)
            }
            e = nxt[e]
        }
    }
    return dist
}

main() {
    let reader = getStdIn()
    let nm = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = nm[0]
    let m1 = nm[1]
    let m2 = nm[2]

    // 建 A 网络
    let headA = Array<Int64>(n + 1, { _ => 0 })
    let toA = Array<Int64>(2 * m1 + 1, { _ => 0 })
    let nxtA = Array<Int64>(2 * m1 + 1, { _ => 0 })
    var ecA: Int64 = 0
    for (i in 0..m1) {
        let uv = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let u = uv[0]
        let v = uv[1]
        ecA += 1
        toA[ecA] = v
        nxtA[ecA] = headA[u]
        headA[u] = ecA
        ecA += 1
        toA[ecA] = u
        nxtA[ecA] = headA[v]
        headA[v] = ecA
    }

    // 建 B 网络
    let headB = Array<Int64>(n + 1, { _ => 0 })
    let toB = Array<Int64>(2 * m2 + 1, { _ => 0 })
    let nxtB = Array<Int64>(2 * m2 + 1, { _ => 0 })
    var ecB: Int64 = 0
    for (i in 0..m2) {
        let uv = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let u = uv[0]
        let v = uv[1]
        ecB += 1
        toB[ecB] = v
        nxtB[ecB] = headB[u]
        headB[u] = ecB
        ecB += 1
        toB[ecB] = u
        nxtB[ecB] = headB[v]
        headB[v] = ecB
    }

    let da1 = bfs(n, headA, toA, nxtA, 1)  // A 网络中从 1 出发
    let db1 = bfs(n, headB, toB, nxtB, 1)  // B 网络中从 1 出发
    let dan = bfs(n, headA, toA, nxtA, n)  // A 网络中从 n 出发
    let dbn = bfs(n, headB, toB, nxtB, n)  // B 网络中从 n 出发

    var ans = INF
    if (da1[n] < ans) { ans = da1[n] }
    if (db1[n] < ans) { ans = db1[n] }
    for (u in 1..n + 1) {
        if (db1[u] < INF && dan[u] < INF) {
            let c = db1[u] + dan[u]
            if (c < ans) { ans = c }
        }
        if (da1[u] < INF && dbn[u] < INF) {
            let c = da1[u] + dbn[u]
            if (c < ans) { ans = c }
        }
    }
    if (ans >= INF) { println(-1) } else { println(ans) }
}
