import std.convert.*
import std.env.*

let MOD: Int64 = 998244353

func powMod(base: Int64, exp: Int64): Int64 {
    var b = base % MOD
    var e = exp
    var r: Int64 = 1
    while (e > 0) {
        if ((e & 1) == 1) {
            r = r * b % MOD
        }
        b = b * b % MOD
        e = e >> 1
    }
    return r
}

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let p = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ x => Int64.parse(x) })
    // p_i < i, 倒序累加 sz
    let sz = Array<Int64>(n + 1, { _ => 1 })
    var i = n
    while (i >= 1) {
        let par = p[i - 1]
        sz[par] += sz[i]
        i -= 1
    }
    var fac: Int64 = 1
    var k: Int64 = 2
    while (k <= n) {
        fac = fac * k % MOD
        k += 1
    }
    var denom: Int64 = 1
    for (v in 1..=n) {
        denom = denom * sz[v] % MOD
    }
    let ans = fac * powMod(denom, MOD - 2) % MOD
    println(ans)
}
