import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let t = reader.readln().getOrThrow()
    let n = Int64.parse(reader.readln().getOrThrow())
    let m = t.size
    let INF: Int64 = 1000000000000
    var dp = Array<Int64>(m + 1, { _ => INF })
    dp[0] = 0
    for (_ in 0..n) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let a = Int64.parse(parts[0])
        let nd = Array<Int64>(m + 1, { _ => INF })
        for (j in 0..=m) {
            nd[j] = dp[j]
        }
        for (k in 1..=a) {
            let s = parts[k]
            let ls = s.size
            for (len in 0..=m) {
                if (dp[len] < INF && len + ls <= m) {
                    if (t[len..(len + ls)] == s) {
                        let ni = len + ls
                        if (dp[len] + 1 < nd[ni]) {
                            nd[ni] = dp[len] + 1
                        }
                    }
                }
            }
        }
        dp = nd
    }
    if (dp[m] >= INF) {
        println(-1)
    } else {
        println(dp[m])
    }
}
