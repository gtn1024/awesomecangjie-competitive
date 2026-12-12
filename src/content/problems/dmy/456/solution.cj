import std.convert.*
import std.env.*

const LOG: Int64 = 19

func jumpUp(up: Array<Array<Int64>>, u0: Int64, steps0: Int64): Int64 {
    var u = u0
    var steps = steps0
    var j: Int64 = 0
    while (steps > 0) {
        if (steps % 2 == 1) {
            u = up[j][u]
        }
        steps = steps / 2
        j = j + 1
    }
    return u
}

func lca(up: Array<Array<Int64>>, depth: Array<Int64>, u0: Int64, v0: Int64): Int64 {
    var u = u0
    var v = v0
    if (depth[u] < depth[v]) {
        let tmp = u
        u = v
        v = tmp
    }
    u = jumpUp(up, u, depth[u] - depth[v])
    if (u == v) {
        return u
    }
    var j = LOG - 1
    while (j >= 0) {
        if (up[j][u] != up[j][v]) {
            u = up[j][u]
            v = up[j][v]
        }
        j = j - 1
    }
    return up[0][u]
}

func addRange(delt: Array<Int64>, l: Int64, r: Int64, v: Int64) {
    delt[l] = delt[l] + v
    delt[r] = delt[r] - v
}

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let nn = n
    let colors = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let head = Array<Int64>(nn + 1, { _ => -1 })
    let tv = Array<Int64>(2 * nn, { _ => 0 })
    let nx = Array<Int64>(2 * nn, { _ => 0 })
    var eidx: Int64 = 0
    for (i in 0..(nn - 1)) {
        let uv = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let u = uv[0]
        let v = uv[1]
        tv[eidx] = v
        nx[eidx] = head[u]
        head[u] = eidx
        eidx = eidx + 1
        tv[eidx] = u
        nx[eidx] = head[v]
        head[v] = eidx
        eidx = eidx + 1
    }
    // 迭代 DFS：求 parent、depth、tin（前序序号）、order
    let parent = Array<Int64>(nn + 1, { _ => 0 })
    let depth = Array<Int64>(nn + 1, { _ => 0 })
    let tin = Array<Int64>(nn + 1, { _ => -1 })
    let order = Array<Int64>(nn, { _ => 0 })
    let stk = Array<Int64>(nn, { _ => 0 })
    let sz = Array<Int64>(nn + 1, { _ => 1 })
    parent[1] = 1
    stk[0] = 1
    var sp: Int64 = 1
    var cnt: Int64 = 0
    while (sp > 0) {
        let u = stk[sp - 1]
        if (tin[u] == -1) {
            tin[u] = cnt
            order[cnt] = u
            cnt = cnt + 1
        }
        if (head[u] == -1) {
            sp = sp - 1
        } else {
            let uv = head[u]
            head[u] = nx[uv]
            let v = tv[uv]
            if (v == parent[u]) {
                continue
            }
            parent[v] = u
            depth[v] = depth[u] + 1
            stk[sp] = v
            sp = sp + 1
        }
    }
    // 子树大小（逆前序累加）
    var ii = cnt - 1
    while (ii >= 1) {
        let u = order[ii]
        let p = parent[u]
        sz[p] = sz[p] + sz[u]
        ii = ii - 1
    }
    // 倍增表
    let up = Array<Array<Int64>>(LOG, { _ => Array<Int64>(nn + 1, { _ => 0 }) })
    for (v in 1..=nn) {
        up[0][v] = parent[v]
    }
    for (j in 1..LOG) {
        for (v in 1..=nn) {
            up[j][v] = up[j - 1][up[j - 1][v]]
        }
    }
    // 每种颜色的两个顶点：若路径长度为奇数则无限制；
    // 否则 r 使两顶点深度相同当且仅当 r 落在路径「中点连通块」。
    let k = nn / 2
    let first = Array<Int64>(k + 1, { _ => 0 })
    let delt = Array<Int64>(nn + 2, { _ => 0 })
    var global: Int64 = 0
    for (i in 0..nn) {
        let c = colors[i]
        let v = i + 1
        if (first[c] == 0) {
            first[c] = v
        } else {
            let u = first[c]
            let l = lca(up, depth, u, v)
            let du = depth[u] - depth[l]
            let dv = depth[v] - depth[l]
            if ((du + dv) % 2 == 1) {
                continue
            }
            if (du == dv) {
                // 两顶点同深度：禁区为全集去掉 l 的两个儿子子树
                let a = jumpUp(up, u, du - 1)
                let b = jumpUp(up, v, dv - 1)
                global = global + 1
                addRange(delt, tin[a], tin[a] + sz[a], -1)
                addRange(delt, tin[b], tin[b] + sz[b], -1)
            } else {
                // 深度不同：禁区为以路径中点为根的子树去掉朝深顶点的一支
                var uu = u
                var vv = v
                var duu = du
                var dvv = dv
                if (duu < dvv) {
                    let tmpU = uu
                    uu = vv
                    vv = tmpU
                    let tmpD = duu
                    duu = dvv
                    dvv = tmpD
                }
                let t = (duu - dvv) / 2
                let m = jumpUp(up, uu, duu - t)
                let a = jumpUp(up, uu, duu - t - 1)
                addRange(delt, tin[m], tin[m] + sz[m], 1)
                addRange(delt, tin[a], tin[a] + sz[a], -1)
            }
        }
    }
    // 差分前缀和：值为 0 的顶点即合法的根
    var acc: Int64 = 0
    var ans: Int64 = 0
    for (i in 0..nn) {
        acc = acc + delt[i]
        if (acc + global == 0) {
            ans = ans + 1
        }
    }
    println(ans)
}
