import std.env.*
import std.convert.*

const MOD: Int64 = 998244353

func powMod(a: Int64, e: Int64): Int64 {
    var base = a % MOD
    var exp = e
    var res: Int64 = 1
    while (exp > 0) {
        if (exp % 2 == 1) {
            res = res * base % MOD
        }
        base = base * base % MOD
        exp = exp / 2
    }
    return res
}

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let nn = n
    let N = 2 * nn

    // 阶乘与阶乘逆元，到 2n
    let fact = Array<Int64>(N + 1, { _ => 0 })
    fact[0] = 1
    for (i in 1..=N) {
        fact[i] = fact[i - 1] * i % MOD
    }
    let invfact = Array<Int64>(N + 1, { _ => 0 })
    invfact[N] = powMod(fact[N], MOD - 2)
    var idx = N
    while (idx >= 1) {
        invfact[idx - 1] = invfact[idx] * idx % MOD
        idx -= 1
    }

    // 2 与 4 的幂
    let p2 = Array<Int64>(nn + 1, { _ => 0 })
    let p4 = Array<Int64>(nn + 1, { _ => 0 })
    p2[0] = 1
    p4[0] = 1
    for (i in 1..=nn) {
        p2[i] = p2[i - 1] * 2 % MOD
        p4[i] = p4[i - 1] * 4 % MOD
    }

    // E[t] = sum_{2u+v=t, u+v<=n} n!/(u!v!(n-u-v)!) * 2^u * 4^v
    let E = Array<Int64>(N + 1, { _ => 0 })
    var u: Int64 = 0
    while (u <= nn) {
        var v: Int64 = 0
        while (v <= nn - u) {
            let t = 2 * u + v
            let w1 = fact[nn] * invfact[u] % MOD
            let w2 = w1 * invfact[v] % MOD
            let w3 = w2 * invfact[nn - u - v] % MOD
            let w4 = w3 * p2[u] % MOD
            let w = w4 * p4[v] % MOD
            E[t] = (E[t] + w) % MOD
            v += 1
        }
        u += 1
    }

    // H[t] = (-1)^t * (2n-t)! * E[t] * t!
    let H = Array<Int64>(N + 1, { _ => 0 })
    for (t in 0..=N) {
        let d = fact[N - t] * E[t] % MOD
        var h = d * fact[t] % MOD
        if (t % 2 == 1) {
            h = (MOD - h) % MOD
        }
        H[t] = h
    }

    // ans[k] = (-1)^k * invfact[k] * sum_{j} H[k+j] * invfact[j]
    for (k in 0..=N) {
        var s: Int64 = 0
        var j: Int64 = 0
        while (j <= N - k) {
            s = (s + H[k + j] * invfact[j]) % MOD
            j += 1
        }
        var ak = s * invfact[k] % MOD
        if (k % 2 == 1) {
            ak = (MOD - ak) % MOD
        }
        println(ak)
    }
}
