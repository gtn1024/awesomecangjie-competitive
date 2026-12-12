import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let nm = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = nm[0]
    let m = nm[1]
    let MOD = 998244353

    // k 最多取 min(n, m)，因为批次人数不能超过 m
    let K = if (n < m) { n } else { m }

    // 线性求 1..K 的逆元
    var inv = Array<Int64>(K + 1, { _ => 0 })
    if (K >= 1) {
        inv[1] = 1
        var i: Int64 = 2
        while (i <= K) {
            inv[i] = (MOD - (MOD / i) * inv[MOD % i] % MOD) % MOD
            i = i + 1
        }
    }

    // c[k] = C(m, k) mod MOD，k = 0..K
    var c = Array<Int64>(K + 1, { _ => 0 })
    c[0] = 1
    var k: Int64 = 1
    while (k <= K) {
        c[k] = c[k - 1] * (m - k + 1) % MOD * inv[k] % MOD
        k = k + 1
    }

    // f[i]：固定总顺序后，前 i 个人的安排方案数
    var f = Array<Int64>(n + 1, { _ => 0 })
    f[0] = 1
    var i: Int64 = 1
    while (i <= n) {
        var s: Int64 = 0
        var lim = if (i < K) { i } else { K }
        var kk: Int64 = 1
        while (kk <= lim) {
            s = (s + f[i - kk] * c[kk]) % MOD
            kk = kk + 1
        }
        f[i] = s
        i = i + 1
    }

    // n!
    var fact: Int64 = 1
    var j: Int64 = 1
    while (j <= n) {
        fact = fact * j % MOD
        j = j + 1
    }

    println(((fact * f[n]) % MOD).toString())
}
