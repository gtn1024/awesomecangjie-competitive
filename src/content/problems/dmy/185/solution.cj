import std.env.*
import std.convert.*

const MOD: Int64 = 998244353

func powMod(a: Int64, e: Int64): Int64 {
    var r: Int64 = 1
    var base = a % MOD
    var ee = e
    while (ee > 0) {
        if (ee % 2 == 1) {
            r = r * base % MOD
        }
        base = base * base % MOD
        ee = ee / 2
    }
    return r
}

// 把 n 个同色砖块分成 k 个颜色连续的块（每块长度在 [1, L]）的方案数，模 MOD
func ways(n: Int64, k: Int64, L: Int64, ck: Array<Int64>, invfk: Int64, fact: Array<Int64>, invfact: Array<Int64>): Int64 {
    if (k == 0) {
        return if (n == 0) { 1 } else { 0 }
    }
    if (k > n) {
        return 0
    }
    var jmax = (n - k) / L
    if (jmax > k) {
        jmax = k
    }
    var s: Int64 = 0
    var sign: Int64 = 1
    var j: Int64 = 0
    while (j <= jmax) {
        let a = n - 1 - j * L
        let c = fact[a] * invfact[a - k + 1] % MOD * invfk % MOD
        let term = c * ck[j] % MOD
        if (sign == 1) {
            s = s + term
            if (s >= MOD) {
                s = s - MOD
            }
        } else {
            s = s - term
            if (s < 0) {
                s = s + MOD
            }
        }
        sign = 0 - sign
        j = j + 1
    }
    return s
}

main() {
    let reader = getStdIn()
    let toks = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let R = toks[0]
    let B = toks[1]
    let K = toks[2]
    let N = if (R > B) { R } else { B }
    let M = N

    // 阶乘与逆阶乘
    let fact = Array<Int64>(N + 1, { _ => 0 })
    let invfact = Array<Int64>(N + 1, { _ => 0 })
    fact[0] = 1
    var i: Int64 = 1
    while (i <= N) {
        fact[i] = fact[i - 1] * i % MOD
        i = i + 1
    }
    invfact[N] = powMod(fact[N], MOD - 2)
    i = N
    while (i >= 1) {
        invfact[i - 1] = invfact[i] * i % MOD
        i = i - 1
    }

    // K+1 个块，颜色交替。开头为红时红块 r1、蓝块 b1；开头为蓝时红块 b1、蓝块 r1
    let r1 = (K + 2) / 2
    let b1 = (K + 1) / 2

    var ckR1 = Array<Int64>(0, { _ => 0 })
    var ckB1 = Array<Int64>(0, { _ => 0 })
    var invfR1: Int64 = 0
    var invfB1: Int64 = 0
    let haveR1 = r1 <= N
    let haveB1 = b1 <= N
    if (haveR1) {
        ckR1 = Array<Int64>(r1 + 1, { j: Int64 => fact[r1] * invfact[j] % MOD * invfact[r1 - j] % MOD })
        invfR1 = invfact[r1 - 1]
    }
    if (haveB1) {
        ckB1 = Array<Int64>(b1 + 1, { j: Int64 => fact[b1] * invfact[j] % MOD * invfact[b1 - j] % MOD })
        if (b1 >= 1) {
            invfB1 = invfact[b1 - 1]
        }
    }

    var ansXor: Int64 = 0
    var L: Int64 = 1
    while (L <= M) {
        var wRR: Int64 = 0
        var wRB: Int64 = 0
        var wBR: Int64 = 0
        var wBB: Int64 = 0
        if (haveR1) {
            wRR = ways(R, r1, L, ckR1, invfR1, fact, invfact)
            wBR = ways(B, r1, L, ckR1, invfR1, fact, invfact)
        }
        if (haveB1) {
            wRB = ways(R, b1, L, ckB1, invfB1, fact, invfact)
            wBB = ways(B, b1, L, ckB1, invfB1, fact, invfact)
        }
        let ans = (wRR * wBB + wRB * wBR) % MOD
        if (ans != 0) {
            ansXor = ansXor ^ (L * ans)
        }
        L = L + 1
    }
    println(ansXor)
}
