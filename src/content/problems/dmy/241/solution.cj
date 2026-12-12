import std.convert.*
import std.env.*

const MOD: Int64 = 998244353

main() {
    let reader = getStdIn()
    let line0 = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let n = Int64.parse(line0[0])
    let m = Int64.parse(line0[1])
    let k = Int64.parse(line0[2])
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    // dp[i]：当前已匹配 B[0..j]，最后一个选中下标为 i 的方案数
    var dp = Array<Int64>(n, { _ => 0 })
    var ndp = Array<Int64>(n, { _ => 0 })
    let ps = Array<Int64>(n + 1, { _ => 0 })

    for (j in 0..m) {
        if (j == 0) {
            let b0 = b[0]
            for (i in 0..n) {
                if (a[i] == b0) { ndp[i] = 1 } else { ndp[i] = 0 }
            }
        } else {
            // 前缀和：ps[t] = sum_{i' < t} dp[i']
            ps[0] = 0
            for (i in 0..n) {
                ps[i + 1] = (ps[i] + dp[i]) % MOD
            }
            let bj = b[j]
            for (i in 0..n) {
                if (a[i] == bj) {
                    // 上一个选中下标 i' 需满足 i' <= i - K，即 sum_{i' < i-K+1} dp[i']
                    let lim = i - k + 1
                    if (lim >= 0) { ndp[i] = ps[lim] } else { ndp[i] = 0 }
                } else {
                    ndp[i] = 0
                }
            }
        }
        let tmp = dp
        dp = ndp
        ndp = tmp
    }

    var ans: Int64 = 0
    for (i in 0..n) {
        ans = (ans + dp[i]) % MOD
    }
    println(ans)
}
