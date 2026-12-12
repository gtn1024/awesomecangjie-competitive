import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let v = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = v[0]
    let cuts = [v[1], v[2], v[3]]
    let dp = Array<Int64>(n + 1, { _ => -1 })
    dp[0] = 0
    var i: Int64 = 1
    while (i <= n) {
        var best: Int64 = -1
        for (x in cuts) {
            if (i >= x && dp[i - x] >= 0 && dp[i - x] + 1 > best) {
                best = dp[i - x] + 1
            }
        }
        dp[i] = best
        i += 1
    }
    println(dp[n])
}
