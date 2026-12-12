import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let n = Int64.parse(first[0])
    let d = Int64.parse(first[1])
    let s = reader.readln().getOrThrow()
    let INF: Int64 = 1000000000
    let nn = n
    let dp = Array<Int64>(nn + 1, { _ => INF })
    let dq = Array<Int64>(nn + 1, { _ => 0 })
    var head: Int64 = 0
    var tail: Int64 = 0
    dp[1] = 0
    dq[tail] = 1
    tail += 1
    var i: Int64 = 2
    while (i <= n) {
        if (s[i - 1] == 49) {
            while (head < tail && dq[head] < i - d) {
                head += 1
            }
            if (head < tail) {
                dp[i] = dp[dq[head]] + 1
            }
            while (head < tail && dp[dq[tail - 1]] >= dp[i]) {
                tail -= 1
            }
            dq[tail] = i
            tail += 1
        }
        i += 1
    }
    if (dp[n] >= INF) {
        println(-1)
    } else {
        println(dp[n])
    }
}
