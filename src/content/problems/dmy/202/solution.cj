import std.env.*
import std.convert.*

const MOD: Int64 = 998244353

func modpow(a: Int64, e: Int64): Int64 {
    var res: Int64 = 1
    var base = a % MOD
    var ee = e
    while (ee > 0) {
        if ((ee & 1) == 1) {
            res = res * base % MOD
        }
        base = base * base % MOD
        ee = ee >> 1
    }
    return res
}

func comb(fact: Array<Int64>, invfact: Array<Int64>, x: Int64, y: Int64): Int64 {
    if (y < 0 || y > x) {
        return 0
    }
    return fact[x] * invfact[y] % MOD * invfact[x - y] % MOD
}

main(): Int64 {
    let reader = getStdIn()
    let nk = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = nk[0]
    let k = nk[1]
    let s = reader.readln().getOrThrow()

    let dig = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) {
        dig[i] = Int64(s[i]) - 48
    }

    // dpref[j] = 前 j 个数字之和
    let dpref = Array<Int64>(n + 1, { _ => 0 })
    for (i in 0..n) {
        dpref[i + 1] = dpref[i] + dig[i]
    }
    let totalD = dpref[n] % MOD

    // k = 0：整个串作为一个数
    if (k == 0) {
        var v: Int64 = 0
        for (i in 0..n) {
            v = (v * 10 + dig[i]) % MOD
        }
        println(v)
        return 0
    }

    // 阶乘与阶乘逆元，用于组合数
    let fact = Array<Int64>(n + 1, { _ => 1 })
    for (i in 1..(n + 1)) {
        fact[i] = fact[i - 1] * i % MOD
    }
    let invfact = Array<Int64>(n + 1, { _ => 1 })
    invfact[n] = modpow(fact[n], MOD - 2)
    var idx = n
    while (idx > 0) {
        invfact[idx - 1] = invfact[idx] * idx % MOD
        idx -= 1
    }

    var ans: Int64 = 0
    var L: Int64 = 0          // 长度为 m 的前缀块 [0, m-1] 的数值
    var R: Int64 = 0          // 长度为 m 的后缀块 [n-m, n-1] 的数值
    var wall: Int64 = totalD  // 所有长度为 m 的连续块数值之和
    var prevR: Int64 = 0      // R(m-1)
    var pw: Int64 = 1         // 10^(m-1)
    for (m in 1..n) {
        L = (L * 10 + dig[m - 1]) % MOD
        R = (dig[n - m] * pw + R) % MOD
        if (m > 1) {
            wall = (10 * ((wall - prevR) % MOD) + (totalD - dpref[m - 1])) % MOD
            if (wall < 0) {
                wall += MOD
            }
        }
        // 贴左或贴右的边界块：块外还有 k-1 个加号
        let cb = comb(fact, invfact, n - m - 1, k - 1)
        ans = (ans + (L + R) % MOD * cb) % MOD
        // 内部块：左右两侧都放加号，共 k-2 个其余加号
        if (m <= n - 2) {
            var inner = (wall - L - R) % MOD
            if (inner < 0) {
                inner += MOD
            }
            let ci = comb(fact, invfact, n - m - 2, k - 2)
            ans = (ans + inner * ci) % MOD
        }
        prevR = R
        pw = pw * 10 % MOD
    }

    println(ans)
    return 0
}
