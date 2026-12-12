import std.env.*
import std.convert.*

main() {
    let MOD: Int64 = 1000000007
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let par = Array<Int64>(n, { _ => 0 })
    let ps = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    for (i in 0..(n - 1)) {
        par[i + 1] = ps[i]
    }
    let x = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let dp0 = Array<Int64>(n, { _ => 0 })
    let dp1 = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) {
        if (x[i] == 1) {
            dp1[i] = 1
        } else {
            dp0[i] = 1
        }
    }
    var u = n - 1
    while (u >= 1) {
        let p = par[u]
        let a0 = dp0[p]
        let a1 = dp1[p]
        let b0 = dp0[u]
        let b1 = dp1[u]
        dp0[p] = (a0 * b1 + a0 * b0) % MOD
        dp1[p] = (a1 * ((b1 + b0) % MOD) + a0 * b1) % MOD
        u -= 1
    }
    println(dp1[0])
}
