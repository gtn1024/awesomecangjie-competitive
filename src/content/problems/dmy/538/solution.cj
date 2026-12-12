import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let c = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let INF: Int64 = 1000000000
    let w = n + 1
    let dp = Array<Int64>(w * w, { _ => 0 })
    for (i in 0..n) {
        dp[i * w + i] = 1
    }
    for (len in 2..=n) {
        for (l in 0..=(n - len)) {
            let r = l + len - 1
            var best: Int64 = INF
            if (c[l] == c[r]) {
                if (len == 2) {
                    best = 1
                } else {
                    best = dp[(l + 1) * w + (r - 1)]
                }
            }
            let base = l * w
            for (k in l..r) {
                let v = dp[base + k] + dp[(k + 1) * w + r]
                if (v < best) {
                    best = v
                }
            }
            dp[base + r] = best
        }
    }
    println(dp[n - 1])
}
