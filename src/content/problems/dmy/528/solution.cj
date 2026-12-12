import std.env.*
import std.convert.*

main() {
    let n = Int64.parse(getStdIn().readln().getOrThrow())
    let a = getStdIn().readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let MOD: Int64 = 998244353
    let w = n + 1
    let sz = w * w
    let mx = Array<Int64>(sz, { _ => 0 })
    for (l in 0..n) {
        var best = l
        for (r in (l + 1)..=n) {
            if (a[r - 1] > a[best]) {
                best = r - 1
            }
            mx[l * w + r] = best
        }
    }
    let f = Array<Int64>(sz, { _ => 0 })
    let g = Array<Int64>(sz, { _ => 0 })
    for (l in 0..=n) {
        f[l * w + l] = 1
    }
    for (len in 1..=n) {
        for (l in 0..=(n - len)) {
            let r = l + len
            let p = mx[l * w + r]
            g[l * w + r] = f[l * w + p] * f[(p + 1) * w + r] % MOD
            var s: Int64 = 0
            for (k in l..r) {
                s = (s + f[l * w + k] * g[k * w + r]) % MOD
            }
            f[l * w + r] = s
        }
    }
    println(g[n])
}
