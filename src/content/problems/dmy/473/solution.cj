import std.env.*
import std.convert.*

let MOD: Int64 = 998244353

main() {
    let reader = getStdIn()
    let head = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = head[0]
    let m = head[1]
    let k = head[2]
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    var dp0 = Array<Int64>(k + 2, { _ => 0 })
    var dp1 = Array<Int64>(k + 2, { _ => 0 })
    dp1[1] = 1
    if (k >= 2) {
        dp0[2] = 1
    }
    var i: Int64 = 0
    while (i < n - 2) {
        let bv = b[i]
        var nd0 = Array<Int64>(k + 2, { _ => 0 })
        var nd1 = Array<Int64>(k + 2, { _ => 0 })
        var t: Int64 = 1
        while (t <= k) {
            let v0 = dp0[t]
            let v1 = dp1[t]
            if (bv == 1) {
                nd1[t] = (nd1[t] + v1) % MOD
            } else if (bv == 2) {
                nd0[t] = (nd0[t] + v1 * (t - 1) + v0) % MOD
                nd1[t] = (nd1[t] + v0) % MOD
                if (t + 1 <= k) {
                    nd0[t + 1] = (nd0[t + 1] + v1) % MOD
                }
            } else {
                nd0[t] = (nd0[t] + v0 * (t - 2)) % MOD
                if (t + 1 <= k) {
                    nd0[t + 1] = (nd0[t + 1] + v0) % MOD
                }
            }
            t += 1
        }
        dp0 = nd0
        dp1 = nd1
        i += 1
    }
    var ans = (dp0[k] + dp1[k]) % MOD
    var c: Int64 = 0
    while (c < k) {
        ans = ans * ((m - c) % MOD) % MOD
        c += 1
    }
    println(ans)
}
