import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow().split(" ", removeEmpty: true)[0])
    let s = reader.readln().getOrThrow().toRuneArray()
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    // dp[i]: 前缀 s[0..i) 变为合法字符串且第 i 个字符为 '1' 的最小代价
    let dp = Array<Int64>(n + 1, { _ => 0 })
    var i = 1
    while (i <= n) {
        var best = dp[i - 1]
        if (i >= 2 && dp[i - 2] < best) {
            best = dp[i - 2]
        }
        if (i >= 3 && dp[i - 3] < best) {
            best = dp[i - 3]
        }
        if (s[i - 1] == r'0') {
            best += a[i - 1]
        }
        dp[i] = best
        i += 1
    }
    println(dp[n])
}
