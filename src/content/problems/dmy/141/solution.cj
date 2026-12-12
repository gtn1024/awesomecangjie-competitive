import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let nm = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = nm[0]
    let m = nm[1]

    // 邻接表（链表式）
    let head = Array<Int64>(n + 1, { _ => 0 })
    let to = Array<Int64>(2 * m + 1, { _ => 0 })
    let nxt = Array<Int64>(2 * m + 1, { _ => 0 })
    var ec: Int64 = 0
    for (_ in 0..m) {
        let uv = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let u = uv[0]
        let v = uv[1]
        ec += 1
        to[ec] = v
        nxt[ec] = head[u]
        head[u] = ec
        ec += 1
        to[ec] = u
        nxt[ec] = head[v]
        head[v] = ec
    }

    // 以 1 为根的 DFS 生成树：dfn/low/sz/par，显式栈避免递归爆栈
    let dfn = Array<Int64>(n + 1, { _ => 0 })
    let low = Array<Int64>(n + 1, { _ => 0 })
    let par = Array<Int64>(n + 1, { _ => 0 })
    let sz = Array<Int64>(n + 1, { _ => 0 })
    let tin2v = Array<Int64>(n + 1, { _ => 0 })
    let diff = Array<Int64>(n + 2, { _ => 0 })
    let stk = Array<Int64>(n + 1, { _ => 0 })
    let ptr = Array<Int64>(n + 1, { _ => 0 })

    var tm: Int64 = 0
    for (s in 1..=n) {
        if (dfn[s] != 0) {
            continue
        }
        tm += 1
        dfn[s] = tm
        low[s] = tm
        sz[s] = 1
        tin2v[tm] = s
        var top: Int64 = 0
        top += 1
        stk[top] = s
        ptr[top] = head[s]
        while (top > 0) {
            let u = stk[top]
            let e = ptr[top]
            if (e != 0) {
                ptr[top] = nxt[e]
                let v = to[e]
                if (dfn[v] == 0) {
                    par[v] = u
                    tm += 1
                    dfn[v] = tm
                    low[v] = tm
                    sz[v] = 1
                    tin2v[tm] = v
                    top += 1
                    stk[top] = v
                    ptr[top] = head[v]
                } else if (v != par[u] && dfn[v] < dfn[u] && dfn[v] < low[u]) {
                    low[u] = dfn[v]
                }
            } else {
                top -= 1
                let p = par[u]
                if (p != 0) {
                    if (low[u] < low[p]) {
                        low[p] = low[u]
                    }
                    sz[p] += sz[u]
                    // 子树 u 是 G - p 的一个连通分量，当且仅当 low[u] >= dfn[p]
                    // 若其中不含 n，则该分量内的所有点都要多记一次重访
                    if (low[u] >= dfn[p]) {
                        let tin = dfn[u]
                        if (!(dfn[n] >= tin && dfn[n] < tin + sz[u])) {
                            diff[tin] += 1
                            diff[tin + sz[u]] -= 1
                        }
                    }
                }
            }
        }
    }

    // 按欧拉序前缀和得到每个点的重访次数，再统计答案分布
    let cnt = Array<Int64>(n + 2, { _ => 0 })
    var run: Int64 = 0
    for (t in 1..=n) {
        run += diff[t]
        cnt[run] += 1
    }
    var ans: Int64 = 0
    run = 0
    for (i in 0..=n) {
        run += cnt[i]
        ans ^= run
    }
    println(ans)
}
