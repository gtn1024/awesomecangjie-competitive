import std.convert.*
import std.env.*
import std.sort.*

main() {
    let MOD: Int64 = 1000000007
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let nn = n
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    // 将 B 按 a 升序排序
    sort(a)
    // 阶乘
    let fact = Array<Int64>(nn + 1, { _ => 0 })
    fact[0] = 1
    for (i in 1..nn + 1) {
        fact[i] = fact[i - 1] * Int64(i) % MOD
    }
    // g[k][z]：从排序后 B_{k+1..n} 中选 z 个点匹配到 A_{a_k+1..n} 的方案数（0 基下标，g[k] 即题解 g[k]）
    let g = Array<Array<UInt32>>(nn + 1, { _ => Array<UInt32>(nn + 1, { _ => 0 }) })
    g[nn][0] = 1
    var k: Int64 = nn
    while (k >= 2) {
        let L = a[k - 1] - a[k - 2]   // k 减小时集合 2 新增的 A 空位数
        let M = nn - k + 1            // 集合 4（B_k..B_n）的大小
        var cur = g[k]
        var step: Int64 = 0
        while (step < L) {
            let nxt = Array<UInt32>(nn + 1, { _ => 0 })
            nxt[0] = cur[0]
            for (z in 1..nn + 1) {
                let rest = M - z + 1  // 新空位被使用时可选用的未匹配 B 点数
                var v: Int64 = Int64(cur[z])
                if (rest > 0) {
                    v += Int64(cur[z - 1]) * rest
                }
                nxt[z] = UInt32(v % MOD)
            }
            cur = nxt
            step += 1
        }
        g[k - 1] = cur
        k -= 1
    }
    // 枚举 k：排序后编号最大（a 最大）的未匹配 B 点；f 逐行维护 f[k-1]
    var ans: Int64 = 0
    var fprev = Array<UInt32>(nn + 1, { _ => 0 })
    fprev[0] = 1
    for (k in 1..nn + 1) {
        let ak = a[k - 1]
        // x：集合 1（A_1..A_{a_k}）与集合 3（B_1..B_{k-1}）之间的边数
        var lo: Int64 = ak + k - nn
        if (lo < 0) {
            lo = 0
        }
        var hi: Int64 = k - 1
        if (hi > ak) {
            hi = ak
        }
        var x: Int64 = lo
        while (x <= hi) {
            let z = nn - k - ak + x  // 集合 4 中剩余需要与集合 2 匹配的点数
            let ways = Int64(fprev[x]) * Int64(g[k][z]) % MOD * fact[Int64(ak - x)] % MOD
            ans = (ans + ways) % MOD
            x += 1
        }
        // 更新 f 到 f[k]：B_1..B_k 中恰好匹配 j 个 A 点的方案数
        let fnext = Array<UInt32>(nn + 1, { _ => 0 })
        fnext[0] = 1
        var jmax: Int64 = k
        if (jmax > ak) {
            jmax = ak
        }
        for (j in 1..jmax + 1) {
            let v = Int64(fprev[j]) + Int64(fprev[j - 1]) * (ak - j + 1)
            fnext[j] = UInt32(v % MOD)
        }
        fprev = fnext
    }
    // 所有 B 点都匹配的完美匹配
    ans = (ans + Int64(fprev[nn])) % MOD
    println(ans)
}
