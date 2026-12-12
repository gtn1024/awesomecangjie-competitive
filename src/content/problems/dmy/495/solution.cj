import std.env.*
import std.convert.*
import std.math.*

main() {
    let reader = getStdIn()
    let nk = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = nk[0]
    let k = nk[1]
    let h = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let nn = n
    let kk = k
    var dp = Array<Int64>(nn, { _ => 0 })
    var i: Int64 = 1
    while (i < nn) {
        var best: Int64 = Int64.Max
        var j: Int64 = if (i - kk > 0) { i - kk } else { 0 }
        while (j < i) {
            let c = dp[j] + abs(h[i] - h[j])
            if (c < best) {
                best = c
            }
            j += 1
        }
        dp[i] = best
        i += 1
    }
    println(dp[nn - 1])
}
