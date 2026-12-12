import std.env.*
import std.convert.*

main(): Int64 {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let nn = n
    var dp = Array<Int64>(nn + 1, { _ => -4611686018427387904 })
    dp[0] = 0
    var i = nn - 1
    while (i >= 0) {
        let ndp = Array<Int64>(nn + 1, { _ => 0 })
        var k = 0
        while (k <= nn) {
            var best = dp[k] + a[i] * k
            if (k > 0) {
                let cand = dp[k - 1] + b[i]
                if (cand > best) {
                    best = cand
                }
            }
            ndp[k] = best
            k += 1
        }
        dp = ndp
        i -= 1
    }
    var ans = dp[0]
    var k = 1
    while (k <= nn) {
        if (dp[k] > ans) {
            ans = dp[k]
        }
        k += 1
    }
    println(ans)
    0
}
