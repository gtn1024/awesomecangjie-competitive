import std.env.*
import std.convert.*

main() {
    let first = getStdIn().readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let m = first[1]
    let x = getStdIn().readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let bonus = Array<Int64>(n + 2, { _ => 0 })
    for (_ in 0..m) {
        let line = getStdIn().readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        bonus[line[0]] = line[1]
    }
    let NEG: Int64 = -1000000000000000000
    var dp = Array<Int64>(n + 2, { _ => NEG })
    var ndp = Array<Int64>(n + 2, { _ => NEG })
    dp[0] = 0
    for (i in 0..n) {
        var best = NEG
        for (c in 0..=i) {
            if (dp[c] > best) {
                best = dp[c]
            }
        }
        ndp[0] = best
        for (c in 0..=i) {
            ndp[c + 1] = dp[c] + x[i] + bonus[c + 1]
        }
        let tmp = dp
        dp = ndp
        ndp = tmp
    }
    var ans = NEG
    for (c in 0..=n) {
        if (dp[c] > ans) {
            ans = dp[c]
        }
    }
    println(ans)
}
