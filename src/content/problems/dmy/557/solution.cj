import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let hn = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let H = hn[0]
    let N = hn[1]
    let INF: Int64 = 1 << 60
    let dp = Array<Int64>(H + 1, { _ => INF })
    dp[0] = 0
    for (_ in 0..N) {
        let ab = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let a = ab[0]
        let b = ab[1]
        var d = 0
        while (d < H) {
            let nd = if (d + a > H) { H } else { d + a }
            if (dp[d] + b < dp[nd]) {
                dp[nd] = dp[d] + b
            }
            d += 1
        }
    }
    println(dp[H])
}
