import std.convert.*
import std.env.*

const MOD: Int64 = 1000000007

func powMod(a: Int64, e: Int64): Int64 {
    var res: Int64 = 1
    var base = a
    var exp = e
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
    let nk = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = nk[0]
    let k = nk[1]
    let s = reader.readln().getOrThrow()
    let a = Array<Int64>(n, { _ => 0 })
    var i: Int64 = 0
    while (i < n) {
        a[i] = Int64(s[i]) - 48
        i += 1
    }
    var ans: Int64 = 0
    if (k == 1) {
        i = 0
        while (i < n) {
            if (a[i] == 0 || a[i] == 4 || a[i] == 8) {
                ans += 1
            }
            i += 1
        }
        println(ans)
        return
    }
    let fac = Array<Int64>(n + 1, { _ => 1 })
    var f: Int64 = 1
    i = 1
    while (i <= n) {
        f = f * i % MOD
        fac[i] = f
        i += 1
    }
    let invFac = Array<Int64>(n + 1, { _ => 1 })
    invFac[n] = powMod(fac[n], MOD - 2)
    var j = n
    while (j >= 1) {
        invFac[j - 1] = invFac[j] * j % MOD
        j -= 1
    }
    let cnt = Array<Int64>(10, { _ => 0 })
    let ky = k - 2
    i = n - 1
    while (i >= 0) {
        let v = a[i]
        var ways: Int64 = 0
        if (i >= ky) {
            ways = fac[i] * invFac[ky] % MOD * invFac[i - ky] % MOD
        }
        var d: Int64 = 0
        while (d < 10) {
            if ((10 * v + d) % 4 == 0) {
                ans = (ans + cnt[d] * ways) % MOD
            }
            d += 1
        }
        cnt[v] += 1
        i -= 1
    }
    println(ans)
}
