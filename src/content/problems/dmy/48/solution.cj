import std.convert.*
import std.env.*

let MOD: Int64 = 998244353

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow()
    let arr = s.toRuneArray()
    let N = n + 1
    var dp = Array<Array<Int64>>(N, { _ => Array<Int64>(N, { _ => 0 }) })
    dp[0][0] = 1
    for (idx in 0..n) {
        let ch = arr[idx]
        var ndp = Array<Array<Int64>>(N, { _ => Array<Int64>(N, { _ => 0 }) })
        // 删除：先把 dp 原样复制
        for (j in 0..=idx) {
            let dpr = dp[j]
            let ndpr = ndp[j]
            for (k in 0..=(idx - j)) {
                ndpr[k] = dpr[k]
            }
        }
        // 保留：按字符类型转移
        if (ch == r'(') {
            for (j in 0..=idx) {
                for (k in 0..=(idx - j)) {
                    let v = dp[j][k]
                    if (v != 0) {
                        let nj = j + 1
                        ndp[nj][k] = (ndp[nj][k] + v) % MOD
                    }
                }
            }
        } else if (ch == r')') {
            for (j in 0..=idx) {
                for (k in 0..=(idx - j)) {
                    let v = dp[j][k]
                    if (v != 0) {
                        if (j > 0) {
                            ndp[j - 1][k] = (ndp[j - 1][k] + v) % MOD
                        } else if (k > 0) {
                            ndp[j + 1][k - 1] = (ndp[j + 1][k - 1] + v) % MOD
                        }
                    }
                }
            }
        } else {
            for (j in 0..=idx) {
                for (k in 0..=(idx - j)) {
                    let v = dp[j][k]
                    if (v != 0) {
                        if (j == 0) {
                            ndp[j + 1][k] = (ndp[j + 1][k] + v) % MOD
                        } else {
                            ndp[j - 1][k + 1] = (ndp[j - 1][k + 1] + v) % MOD
                        }
                    }
                }
            }
        }
        dp = ndp
    }
    var ans: Int64 = 0
    let d0 = dp[0]
    for (k in 0..=n) {
        ans = (ans + d0[k]) % MOD
    }
    println(ans)
}
