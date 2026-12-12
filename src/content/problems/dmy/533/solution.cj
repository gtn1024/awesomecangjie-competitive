import std.env.*
import std.convert.*

main() {
    let MOD: Int64 = 998244353
    let t = getStdIn().readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = t[0]
    let k = t[1]
    let s = k - n
    let mx = n * (n - 1) / 2
    if (s < 0 || s > mx) {
        println(0)
    } else {
        let dp = Array<Int64>(mx + 1, { _ => 0 })
        dp[0] = 2
        for (i in 2..=n) {
            let w = i - 1
            var x = mx
            while (x >= w) {
                dp[x] = (dp[x] + dp[x - w]) % MOD
                x -= 1
            }
        }
        println(dp[s])
    }
}
