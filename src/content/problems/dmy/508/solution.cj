import std.env.*
import std.convert.*

func solve(reader: ConsoleReader): Unit {
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let dp = Array<Int64>(n + 1, { _ => 1 })
    var ans: Int64 = 1
    var j: Int64 = 1
    while (j <= n) {
        if (dp[j] > ans) {
            ans = dp[j]
        }
        var m = j + j
        while (m <= n) {
            if (s[m - 1] > s[j - 1] && dp[j] + 1 > dp[m]) {
                dp[m] = dp[j] + 1
            }
            m += j
        }
        j += 1
    }
    println(ans)
}

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    var k: Int64 = 0
    while (k < t) {
        solve(reader)
        k += 1
    }
}
