import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let rs = reader.readln().getOrThrow().toRuneArray()
    let MOD: Int64 = 1000000007
    var dp = Array<Int64>(n + 2, { _ => 0 })
    let pre = Array<Int64>(n + 2, { _ => 0 })
    dp[1] = 1
    for (i in 1..n) {
        pre[0] = 0
        for (k in 1..=i) {
            pre[k] = (pre[k - 1] + dp[k]) % MOD
        }
        let ndp = Array<Int64>(n + 2, { _ => 0 })
        if (rs[i - 1] == r'<') {
            for (j in 1..=(i + 1)) {
                ndp[j] = pre[j - 1]
            }
        } else {
            for (j in 1..=(i + 1)) {
                ndp[j] = (pre[i] - pre[j - 1] + MOD) % MOD
            }
        }
        dp = ndp
    }
    var ans: Int64 = 0
    for (j in 1..=n) {
        ans = (ans + dp[j]) % MOD
    }
    println(ans)
}
