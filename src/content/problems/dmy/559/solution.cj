import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let pre = Array<Int64>(n + 1, { _ => 0 })
    for (i in 0..n) {
        pre[i + 1] = pre[i] + a[i]
    }
    let g = Array<Int64>(n, { _ => 0 })
    for (l in 1..n) {
        let m = l / 2
        var v = 2 * pre[m]
        if (l % 2 == 1) {
            v += a[m]
        }
        g[l] = v
    }
    let dp = Array<Int64>(n + 1, { _ => 0 })
    for (l in 0..n) {
        let sz = l + 1
        for (s in sz..=n) {
            let cand = dp[s - sz] + g[l]
            if (cand > dp[s]) {
                dp[s] = cand
            }
        }
    }
    println(dp[n])
}
