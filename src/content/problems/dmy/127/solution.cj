import std.env.*
import std.convert.*
import std.collection.*

main() {
    let MOD: Int64 = 998244353
    let inv2: Int64 = 499122177
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let nn = first[0]
    let m = first[1]
    var adj = ArrayList<ArrayList<Int64>>()
    var i: Int64 = 0
    while (i < nn) {
        adj.add(ArrayList<Int64>())
        i += 1
    }
    var eu = Array<Int64>(m, { _ => 0 })
    var ev = Array<Int64>(m, { _ => 0 })
    var j: Int64 = 0
    while (j < m) {
        let l = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let u = l[0] - 1
        let v = l[1] - 1
        eu[j] = u
        ev[j] = v
        adj[u].add(v)
        adj[v].add(u)
        j += 1
    }
    // BFS 求连通分量并二染色，同时统计每个分量两部的大小
    var comp = Array<Int64>(nn, { _ => -1 })
    var col = Array<Int64>(nn, { _ => -1 })
    var c0 = Array<Int64>(nn, { _ => 0 })
    var c1 = Array<Int64>(nn, { _ => 0 })
    var cm = Array<Int64>(nn, { _ => 0 })
    var k: Int64 = 0
    var ok = true
    var q = Array<Int64>(nn, { _ => 0 })
    var v: Int64 = 0
    while (v < nn) {
        if (comp[v] == -1) {
            var head: Int64 = 0
            var tail: Int64 = 0
            q[tail] = v
            tail += 1
            comp[v] = k
            col[v] = 0
            var cnt0: Int64 = 1
            var cnt1: Int64 = 0
            while (head < tail) {
                let x = q[head]
                head += 1
                for (y in adj[x]) {
                    if (comp[y] == -1) {
                        comp[y] = k
                        if (col[x] == 0) {
                            col[y] = 1
                            cnt1 += 1
                        } else {
                            col[y] = 0
                            cnt0 += 1
                        }
                        q[tail] = y
                        tail += 1
                    } else if (col[y] == col[x]) {
                        ok = false
                    }
                }
            }
            c0[k] = cnt0
            c1[k] = cnt1
            k += 1
        }
        v += 1
    }
    // 统计每个分量内部的边数
    var jj: Int64 = 0
    while (jj < m) {
        cm[comp[eu[jj]]] += 1
        jj += 1
    }
    var ans: Int64 = 0
    if (!ok || k > 3) {
        ans = 0
    } else if (k == 1) {
        // 加两条边都要异色且不重复：C(g, 2)，g = a*b - m
        let g = (c0[0] * c1[0] - m) % MOD
        ans = g * ((g - 1 + MOD) % MOD) % MOD * inv2 % MOD
    } else if (k == 2) {
        let aA = c0[0]
        let bA = c1[0]
        let aB = c0[1]
        let bB = c1[1]
        let cross = ((aA + bA) % MOD) * ((aB + bB) % MOD) % MOD
        // 两条都跨分量时需 color(u)^color(v) 相同
        let t0 = (aA * aB + bA * bB) % MOD
        let t1 = (aA * bB + bA * aB) % MOD
        let gA = (aA * bA - cm[0]) % MOD
        let gB = (aB * bB - cm[1]) % MOD
        ans = cross * ((gA + gB) % MOD) % MOD
        ans = (ans + t0 * ((t0 - 1 + MOD) % MOD) % MOD * inv2) % MOD
        ans = (ans + t1 * ((t1 - 1 + MOD) % MOD) % MOD * inv2) % MOD
    } else {
        // 三条边连通 3 个分量必须构成一棵覆盖三者的树
        let sA = (c0[0] + c1[0]) % MOD
        let sB = (c0[1] + c1[1]) % MOD
        let sC = (c0[2] + c1[2]) % MOD
        ans = sA * sB % MOD * sC % MOD * ((sA + sB + sC) % MOD) % MOD
    }
    println(ans)
}
