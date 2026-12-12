import std.convert.*
import std.env.*

let MOD: Int64 = 998244353

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    var B: Int64 = 1
    while ((B + 1) * (B + 1) <= n) {
        B += 1
    }
    let SQ = B
    // 小硬币 f[j]
    var f = Array<Int64>(n + 1, { _ => 0 })
    f[0] = 1
    for (i in 1..=SQ) {
        let nf = Array<Int64>(n + 1, { _ => 0 })
        var s = Array<Int64>(n + 1, { _ => 0 })
        for (j in 0..=n) {
            let a = f[j]
            let b = if (j >= i) { s[j - i] } else { 0 }
            s[j] = (a + b) % MOD
            var val = s[j]
            let lim = (i + 1) * i
            if (j >= lim) {
                val = (val - s[j - lim] + MOD) % MOD
            }
            nf[j] = val
        }
        f = nf
    }
    // 大硬币 g[i][j]: 恰好 i 枚大硬币凑成 j
    let g = Array<Array<Int64>>(SQ + 1, { _ => Array<Int64>(n + 1, { _ => 0 }) })
    g[0][0] = 1
    for (i in 1..=SQ) {
        let gi = g[i]
        let gim1 = g[i - 1]
        for (j in 0..=n) {
            var v: Int64 = 0
            if (j >= SQ + 1) {
                v = gim1[j - (SQ + 1)]
            }
            if (j >= i) {
                v = (v + gi[j - i]) % MOD
            }
            gi[j] = v
        }
    }
    var ans: Int64 = 0
    for (i in 0..=SQ) {
        let gi = g[i]
        for (j in 0..=n) {
            if (gi[j] != 0) {
                ans = (ans + gi[j] * f[n - j]) % MOD
            }
        }
    }
    println(ans)
}
