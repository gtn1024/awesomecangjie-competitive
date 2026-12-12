import std.convert.*
import std.env.*

let MOD: Int64 = 998244353

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow().toRuneArray()
    let C = Array<Array<Int64>>(n + 1, { _ => Array<Int64>(n + 1, { _ => 0 }) })
    for (i in 0..=n) {
        C[i][0] = 1
        C[i][i] = 1
    }
    for (i in 2..=n) {
        for (j in 1..i) {
            C[i][j] = (C[i - 1][j - 1] + C[i - 1][j]) % MOD
        }
    }
    let N = n + 2
    let dp = Array<Array<Array<Int64>>>(N, { _ => Array<Array<Int64>>(N, { _ => Array<Int64>(2, { _ => 0 }) }) })
    for (i in 1..=n) {
        if (s[i - 1] == r'w') {
            dp[i][i][0] = 1
            dp[i][i][1] = 0
        } else {
            dp[i][i][0] = 0
            dp[i][i][1] = 1
        }
    }
    var len: Int64 = 2
    while (len <= n) {
        var l: Int64 = 1
        while (l + len - 1 <= n) {
            let r = l + len - 1
            var i = l
            while (i < r) {
                let comb = C[r - l - 1][i - l]
                var k: Int64 = 0
                while (k < 2) {
                    if (dp[l][i][k] != 0) {
                        var k2: Int64 = 0
                        while (k2 < 2) {
                            if (dp[i + 1][r][k2] != 0) {
                                let base = dp[l][i][k] * dp[i + 1][r][k2] % MOD * comb % MOD
                                if (k == k2) {
                                    dp[l][r][k] = (dp[l][r][k] + base) % MOD
                                } else {
                                    dp[l][r][0] = (dp[l][r][0] + base) % MOD
                                    dp[l][r][1] = (dp[l][r][1] + base) % MOD
                                }
                            }
                            k2 += 1
                        }
                    }
                    k += 1
                }
                i += 1
            }
            l += 1
        }
        len += 1
    }
    println("${dp[1][n][0]} ${dp[1][n][1]}")
}
