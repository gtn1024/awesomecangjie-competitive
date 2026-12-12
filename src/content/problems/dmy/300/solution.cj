import std.env.*
import std.convert.*

func canCollect(
    limit: Int32,
    n: Int64,
    k: Int64,
    order: Array<Int32>,
    parent: Array<Int32>,
    depth: Array<Int32>,
    fruit: Array<Int64>,
    mutant: Array<Bool>,
    dp0: Array<Int64>,
    dp1: Array<Int64>
): Bool {
    var count: Int64 = 0
    while (count < n) {
        let u = Int64(order[count])
        if (depth[u] > limit) {
            break
        }
        dp0[u] = 0
        dp1[u] = fruit[u - 1]
        count += 1
    }

    var i = count - 1
    while (i > 0) {
        let u = Int64(order[i])
        let p = Int64(parent[u])
        let best = if (dp0[u] > dp1[u]) { dp0[u] } else { dp1[u] }
        dp0[p] += best
        if (mutant[p] || mutant[u]) {
            dp1[p] += dp0[u]
        } else {
            dp1[p] += best
        }
        i -= 1
    }

    let rootBest = if (dp0[1] > dp1[1]) { dp0[1] } else { dp1[1] }
    return rootBest >= k
}

main(): Int64 {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let m = first[1]
    let k = first[2]

    let head = Array<Int32>(n + 1, { _ => 0 })
    let to = Array<Int32>(2 * n, { _ => 0 })
    let next = Array<Int32>(2 * n, { _ => 0 })
    var edgeCount: Int64 = 1
    for (_ in 1..n) {
        let edge = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let u = edge[0]
        let v = edge[1]
        to[edgeCount] = Int32(v)
        next[edgeCount] = head[u]
        head[u] = Int32(edgeCount)
        edgeCount += 1
        to[edgeCount] = Int32(u)
        next[edgeCount] = head[v]
        head[v] = Int32(edgeCount)
        edgeCount += 1
    }

    let fruit = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let mutantNodes = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let mutant = Array<Bool>(n + 1, { _ => false })
    for (i in 0..m) {
        mutant[mutantNodes[i]] = true
    }

    let parent = Array<Int32>(n + 1, { _ => 0 })
    let depth = Array<Int32>(n + 1, { _ => 0 })
    let order = Array<Int32>(n, { _ => 0 })
    order[0] = 1
    depth[1] = 1
    var count: Int64 = 1
    var index: Int64 = 0
    var maxDepth: Int32 = 1
    while (index < count) {
        let u = Int64(order[index])
        var e = Int64(head[u])
        while (e != 0) {
            let v = Int64(to[e])
            if (v != Int64(parent[u])) {
                parent[v] = Int32(u)
                depth[v] = depth[u] + 1
                if (depth[v] > maxDepth) {
                    maxDepth = depth[v]
                }
                order[count] = Int32(v)
                count += 1
            }
            e = Int64(next[e])
        }
        index += 1
    }

    let dp0 = Array<Int64>(n + 1, { _ => 0 })
    let dp1 = Array<Int64>(n + 1, { _ => 0 })
    if (!canCollect(maxDepth, n, k, order, parent, depth, fruit, mutant, dp0, dp1)) {
        println("-1")
        return 0
    }

    var left: Int32 = 1
    var right = maxDepth
    while (left < right) {
        let mid = left + (right - left) / 2
        if (canCollect(mid, n, k, order, parent, depth, fruit, mutant, dp0, dp1)) {
            right = mid
        } else {
            left = mid + 1
        }
    }
    println(left)
    return 0
}
