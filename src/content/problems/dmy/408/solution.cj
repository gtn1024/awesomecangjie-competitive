import std.convert.*
import std.env.*

const MOD: Int64 = 998244353

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let nn = n
    // prev[i]：a[i] 上一次出现的位置，首次出现则为 0
    var prev = Array<Int64>(nn + 1, { _ => 0 })
    var last = Array<Int64>(nn + 1, { _ => 0 })
    for (i in 1..=nn) {
        prev[i] = last[a[i - 1]]
        last[a[i - 1]] = i
    }
    // nxt[i]：a[i] 下一次出现的位置，最后一次出现则为 n + 1
    var nxt = Array<Int64>(nn + 2, { _ => 0 })
    var last2 = Array<Int64>(nn + 1, { _ => nn + 1 })
    var i = nn
    while (i >= 1) {
        nxt[i] = last2[a[i - 1]]
        last2[a[i - 1]] = i
        i -= 1
    }
    // f[i]：恰好以位置 i 结尾（最早结束位置为 i）的不同非空子序列个数
    // f[0] = 1 代表空序列；f[i] = sum_{j=prev[i]}^{i-1} f[j]，前缀和优化
    var f = Array<Int64>(nn + 1, { _ => 0 })
    var pref = Array<Int64>(nn + 1, { _ => 0 })
    f[0] = 1
    pref[0] = 1
    for (i in 1..=nn) {
        var x = pref[i - 1]
        if (prev[i] > 0) {
            x -= pref[prev[i] - 1]
        }
        if (x < 0) {
            x += MOD
        }
        f[i] = x
        pref[i] = (pref[i - 1] + f[i]) % MOD
    }
    // g[i]：恰好以位置 i 开始（最新开始位置为 i）的不同非空子序列个数
    // g[n+1] = 1 代表空序列；g[i] = sum_{j=i+1}^{nxt[i]} g[j]
    // sufg[i] = sum_{k=i}^{n+1} g[k]，即 a[i..n] 的不同子序列数（含空序列）
    var g = Array<Int64>(nn + 2, { _ => 0 })
    var sufg = Array<Int64>(nn + 3, { _ => 0 })
    g[nn + 1] = 1
    sufg[nn + 1] = 1
    var j = nn
    while (j >= 1) {
        var x = sufg[j + 1] - sufg[nxt[j] + 1]
        if (x < 0) {
            x += MOD
        }
        g[j] = x
        sufg[j] = (sufg[j + 1] + g[j]) % MOD
        j -= 1
    }
    // 答案 = sum_i f[i] * sufg[i+1]^2
    var ans: Int64 = 0
    for (i in 1..=nn) {
        let t = sufg[i + 1] * sufg[i + 1] % MOD
        ans = (ans + f[i] * t) % MOD
    }
    println(ans)
}
