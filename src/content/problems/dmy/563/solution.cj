import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let sc = reader.readln().getOrThrow().toArray()
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let hb = "hard".toArray()
    let inf: Int64 = 1 << 60
    var dp = Array<Int64>(4, { _ => inf })
    dp[0] = 0
    var i: Int64 = 0
    while (i < n) {
        let c = sc[i]
        let cost = a[i]
        var nd = Array<Int64>(4, { _ => inf })
        for (j in 0..4) {
            nd[j] = dp[j] + cost
        }
        for (j in 0..4) {
            if (j == 3 && c == hb[3]) {
                continue
            } else if (j < 3 && c == hb[j]) {
                if (dp[j] < nd[j + 1]) { nd[j + 1] = dp[j] }
            } else {
                if (dp[j] < nd[j]) { nd[j] = dp[j] }
            }
        }
        dp = nd
        i += 1
    }
    var ans = dp[0]
    for (j in 1..4) {
        if (dp[j] < ans) { ans = dp[j] }
    }
    println(ans)
}
