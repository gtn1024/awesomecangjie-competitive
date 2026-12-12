import std.convert.*
import std.env.*

const MOD: Int64 = 998244353

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    // C[u][v] = #{x != y : 1 <= x,y <= n, x*u > y*v}, u,v in 1..10
    var C = Array<Array<Int64>>(10, { _ => Array<Int64>(10, { _ => 0 }) })
    for (u in 1..=10) {
        for (v in 1..=10) {
            var g: Int64 = 0
            for (x in 1..=n) {
                let t = (x * u - 1) / v
                g += if (t < n) { t } else { n }
            }
            var c = g
            if (u > v) {
                c -= n
            }
            C[u - 1][v - 1] = c
        }
    }

    // S = sum_{i<j} C(a_i, a_j)
    var seen = Array<Int64>(10, { _ => 0 })
    var s: Int64 = 0
    for (j in 0..a.size) {
        let v = a[j]
        for (u in 1..=10) {
            if (seen[u - 1] > 0) {
                s = (s + C[u - 1][v - 1] * seen[u - 1]) % MOD
            }
        }
        seen[v - 1] += 1
    }

    // (n-2)! mod MOD
    var fact: Int64 = 1
    var k: Int64 = 2
    while (k <= n - 2) {
        fact = fact * k % MOD
        k += 1
    }

    println((s * fact) % MOD)
}
