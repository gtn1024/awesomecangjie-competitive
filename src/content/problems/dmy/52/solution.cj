import std.convert.*
import std.env.*

let MOD: Int64 = 998244353

main(): Int64 {
    let reader = getStdIn()
    let v = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let a = v[0]
    let b = v[1]
    let c = v[2]
    let n = v[3]
    let m = v[4]
    var V: Int64 = a
    if (b > V) { V = b }
    if (c > V) { V = c }
    if (n > V) { V = n }
    if (m > V) { V = m }
    let N = V + 1
    let C = Array<Array<Int64>>(N, { _ => Array<Int64>(N, { _ => 0 }) })
    for (i in 0..=V) {
        C[i][0] = 1
        C[i][i] = 1
    }
    for (i in 2..=V) {
        for (j in 1..i) {
            C[i][j] = (C[i - 1][j - 1] + C[i - 1][j]) % MOD
        }
    }
    func comb(n0: Int64, k: Int64): Int64 {
        if (k < 0 || k > n0 || n0 < 0) {
            return 0
        }
        return C[n0][k]
    }
    var ans: Int64 = 0
    var i: Int64 = 0
    while (i <= n) {
        if (i <= b) {
            var j: Int64 = 0
            while (j <= m) {
                if (i + j <= b && (n - i) <= a && (m - j) <= c) {
                    let term = comb(a, n - i) * comb(b, i) % MOD
                    let term2 = term * comb(b - i, j) % MOD
                    let term3 = term2 * comb(c, m - j) % MOD
                    ans = (ans + term3) % MOD
                }
                j += 1
            }
        }
        i += 1
    }
    println(ans)
    return 0
}
