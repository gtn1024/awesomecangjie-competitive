import std.env.*
import std.convert.*

const MOD: Int64 = 1000000007

func popcount(x: Int64): Int64 {
    var t = x
    var c: Int64 = 0
    while (t > 0) {
        c += t & 1
        t >>= 1
    }
    return c
}

func qpow(a: Int64, e: Int64): Int64 {
    var base = a % MOD
    var exp = e
    var res: Int64 = 1
    while (exp > 0) {
        if (exp % 2 == 1) {
            res = res * base % MOD
        }
        base = base * base % MOD
        exp >>= 1
    }
    return res
}

main() {
    let reader = getStdIn()
    let bits = reader.readln().getOrThrow().split(" ", removeEmpty: true)[0].toRuneArray()
    let k = Int64.parse(reader.readln().getOrThrow().split(" ", removeEmpty: true)[0])
    let n = bits.size
    if (k == 0) {
        println(1)
    } else {
        let steps = Array<Int64>(1001, { _ => 0 })
        for (c in 2..=1000) {
            steps[c] = 1 + steps[popcount(c)]
        }
        let fact = Array<Int64>(n + 1, { _ => 1 })
        for (i in 1..=n) {
            fact[i] = fact[i - 1] * i % MOD
        }
        let invfact = Array<Int64>(n + 1, { _ => 1 })
        invfact[n] = qpow(fact[n], MOD - 2)
        var i = n
        while (i > 0) {
            invfact[i - 1] = invfact[i] * i % MOD
            i -= 1
        }
        let cnt = Array<Int64>(n + 2, { _ => 0 })
        var used: Int64 = 0
        for (p in 0..n) {
            if (bits[p] == r'1') {
                let r = n - 1 - p
                for (j in 0..=r) {
                    let comb = fact[r] * invfact[j] % MOD * invfact[r - j] % MOD
                    cnt[used + j] = (cnt[used + j] + comb) % MOD
                }
                used += 1
            }
        }
        cnt[used] = (cnt[used] + 1) % MOD
        var ans: Int64 = 0
        for (c in 1..=n) {
            if (steps[c] == k - 1) {
                ans = (ans + cnt[c]) % MOD
            }
        }
        if (k == 1) {
            ans = (ans - 1 + MOD) % MOD
        }
        println(ans)
    }
}
