import std.env.*
import std.convert.*

const MOD = 998244353

main() {
    let reader = getStdIn()
    let nmk = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let n = nmk[0]
    let m = nmk[1]
    let k = nmk[2]
    let nn = n
    var C = Array<Array<Int64>>(nn + 1, { _ => Array<Int64>(nn + 1, { _ => 0 }) })
    for (i in 0..=nn) {
        C[i][0] = 1
        for (j in 1..=i) {
            C[i][j] = (C[i - 1][j - 1] + C[i - 1][j]) % MOD
        }
    }
    var dp = Array<Array<Int64>>(m + 1, { _ => Array<Int64>(nn + 1, { _ => 0 }) })
    dp[0][0] = 1
    for (i in 1..=m) {
        for (j in 0..=nn) {
            var p: Int64 = 0
            let maxp = if (j < k) { j } else { k }
            while (p <= maxp) {
                dp[i][j] = (dp[i][j] + dp[i - 1][j - p] * C[nn - (j - p)][p]) % MOD
                p += 1
            }
        }
    }
    println(dp[m][nn])
}
