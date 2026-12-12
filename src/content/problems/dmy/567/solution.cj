import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let c = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let xs = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let want = Array<Bool>(n + 1, { _ => false })
    for (x in xs) {
        want[x] = true
    }
    let INF: Int64 = 4000000000000000000
    var dp = Array<Int64>(n + 2, { _ => INF })
    var nd = Array<Int64>(n + 2, { _ => INF })
    dp[0] = 0
    for (i in 1..=n) {
        for (t in 0..=n) {
            nd[t] = INF
        }
        var curmin = c[i - 1]
        for (j in 0..i) {
            if (j > 0) {
                let v = c[i - j - 1]
                if (v < curmin) {
                    curmin = v
                }
            }
            let v = dp[j]
            if (v < INF) {
                let cand = v + a[i - 1] + curmin
                if (cand < nd[j + 1]) {
                    nd[j + 1] = cand
                }
                if (!want[i] && v < nd[j]) {
                    nd[j] = v
                }
            }
        }
        let tmp = dp
        dp = nd
        nd = tmp
    }
    var ans = INF
    for (j in 0..=n) {
        if (dp[j] < ans) {
            ans = dp[j]
        }
    }
    println(ans)
}
