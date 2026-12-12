import std.console.*
import std.convert.*

main(): Int64 {
    let reader = Console.stdIn
    let n = Int64.parse(reader.readln().getOrThrow())
    let nn = n
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    // 读 n-1 条边
    var eu = Array<Int64>(nn - 1, { _ => 0 })
    var ev = Array<Int64>(nn - 1, { _ => 0 })
    for (i in 0..nn - 1) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        eu[i] = line[0]
        ev[i] = line[1]
    }

    // 紧凑邻接表（CSR）
    let deg = Array<Int64>(nn + 2, { _ => 0 })
    for (i in 0..nn - 1) {
        deg[eu[i]] += 1
        deg[ev[i]] += 1
    }
    let head = Array<Int64>(nn + 2, { _ => 0 })
    var total: Int64 = 0
    for (v in 1..=nn) {
        head[v] = total
        total += deg[v]
    }
    let adj = Array<Int64>(total, { _ => 0 })
    let cur = Array<Int64>(nn + 2, { _ => 0 })
    for (i in 0..nn - 1) {
        let u = eu[i]
        let v = ev[i]
        adj[head[u] + cur[u]] = v
        cur[u] += 1
        adj[head[v] + cur[v]] = u
        cur[v] += 1
    }

    // BFS 求父节点和后序（order 反转即后序）
    let parent = Array<Int64>(nn + 1, { _ => 0 })
    let order = Array<Int64>(nn, { _ => 0 })
    var oc: Int64 = 0
    let visited = Array<Bool>(nn + 1, { _ => false })
    visited[1] = true
    order[0] = 1
    oc = 1
    var qh: Int64 = 0
    while (qh < oc) {
        let u = order[qh]
        qh += 1
        var j = head[u]
        let e = j + deg[u]
        while (j < e) {
            let w = adj[j]
            if (!visited[w]) {
                visited[w] = true
                parent[w] = u
                order[oc] = w
                oc += 1
            }
            j += 1
        }
    }

    // sub[v] = 子树点权和，反向 BFS 累加
    let sub = Array<Int64>(nn + 1, { _ => 0 })
    for (i in 0..nn) {
        let v = order[i]
        sub[v] = a[v - 1]
    }
    var idx = nn - 1
    while (idx >= 1) {
        let v = order[idx]
        sub[parent[v]] += sub[v]
        idx -= 1
    }

    // 判定：根 sub[1]==0；非根 sub[v]<=0
    var ok = (sub[1] == Int64(0))
    if (ok) {
        for (v in 2..=nn) {
            if (sub[v] > Int64(0)) {
                ok = false
                break
            }
        }
    }
    if (!ok) {
        println("NO")
        return 0
    }

    // 构造操作：每个 a[w]<0 的节点 w 从最近的有剩余正容量的祖先贪心取 |a[w]|
    // rem[u] = u 的剩余正容量（初始为 max(0, a[u])）
    let rem = Array<Int64>(nn + 1, { _ => 0 })
    for (v in 1..=nn) {
        let av = a[v - 1]
        if (av > Int64(0)) {
            rem[v] = av
        }
    }

    // DFS 维护路径栈 pathArr[0..pathLen-1]（从根到当前节点），pathLen-1 是当前节点
    let childPtr = Array<Int64>(nn + 1, { _ => 0 })
    let pathArr = Array<Int64>(nn + 1, { _ => 0 })
    var pathLen: Int64 = 0
    let stack = Array<Int64>(nn + 1, { _ => 0 })
    var sp: Int64 = 0
    let opU = Array<Int64>(nn + 1, { _ => 0 })
    let opV = Array<Int64>(nn + 1, { _ => 0 })
    let opX = Array<Int64>(nn + 1, { _ => 0 })
    var opCount: Int64 = 0

    stack[0] = 1
    sp = 1
    while (sp > 0) {
        let u = stack[sp - 1]
        if (childPtr[u] == Int64(0)) {
            // 首次进入 u：压入路径
            pathArr[pathLen] = u
            pathLen += 1
            // 若 a[u]<0，从最近容量祖先贪心取 |a[u]|
            let au = a[u - 1]
            if (au < Int64(0)) {
                var need = -au
                var pi = pathLen - 2
                while (pi >= 0 && need > Int64(0)) {
                    let anc = pathArr[pi]
                    if (rem[anc] > Int64(0)) {
                        let take = if (rem[anc] <= need) { rem[anc] } else { need }
                        opU[opCount] = anc
                        opV[opCount] = u
                        opX[opCount] = take
                        opCount += 1
                        rem[anc] -= take
                        need -= take
                    }
                    pi -= 1
                }
            }
        }
        if (childPtr[u] < deg[u]) {
            let ci = childPtr[u]
            childPtr[u] = ci + 1
            let w = adj[head[u] + ci]
            if (w != parent[u]) {
                stack[sp] = w
                sp += 1
            }
        } else {
            pathLen -= 1
            sp -= 1
        }
    }

    println("YES")
    println(opCount)
    for (i in 0..opCount) {
        println("${opU[i]} ${opV[i]} ${opX[i]}")
    }
    return 0
}
