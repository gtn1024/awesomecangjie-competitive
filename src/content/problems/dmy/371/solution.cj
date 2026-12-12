import std.env.*

main() {
    let reader = getStdIn()
    // n 可达 10^2000，按字符串读入
    let ns = reader.readln().getOrThrow()
    let t = reader.readln().getOrThrow()
    let L = ns.size
    let m = t.size
    let mod = 998244353
    let size = m + 1
    // 各位数字
    let nd = Array<Int64>(L, { i: Int64 => Int64(ns[i]) - 48 })
    let td = Array<Int64>(m, { i: Int64 => Int64(t[i]) - 48 })
    var loose = Array<Int64>(size, { _: Int64 => 0 })
    // jt：与 n 前缀完全一致（紧贴）的路径上，已匹配 t 的最长前缀长度
    var jt: Int64 = 0
    for (i in 0..L) {
        let d = nd[i]
        var nxt = Array<Int64>(size, { _: Int64 => 0 })
        // 已松绑（前缀严格小于 n）的状态转移：
        // 状态 j（j < m）只有一位数字 t[j] 能推进到 j+1，其余 9 位保持 j；
        // 状态 m 已完全匹配，任何数字都保持 m
        for (j in 0..size) {
            if (j < m) {
                nxt[j] = (9 * loose[j] + (if (j > 0) { loose[j - 1] } else { 0 })) % mod
            } else {
                nxt[j] = (10 * loose[j] + loose[j - 1]) % mod
            }
        }
        // 紧贴路径选择比 d 小的数字，进入松绑状态
        if (jt < m) {
            let adv = if (td[jt] < d) { 1 } else { 0 }
            nxt[jt] = (nxt[jt] + d - adv) % mod
            if (adv == 1) {
                nxt[jt + 1] = (nxt[jt + 1] + 1) % mod
            }
        } else {
            nxt[m] = (nxt[m] + d) % mod
        }
        // 紧贴路径自身选数字 d
        if (jt < m && td[jt] == d) {
            jt = jt + 1
        }
        loose = nxt
    }
    let ans = (loose[m] + (if (jt == m) { 1 } else { 0 })) % mod
    println(ans)
}
