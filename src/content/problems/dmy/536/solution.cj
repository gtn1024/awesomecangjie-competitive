import std.env.*
import std.convert.*
import std.sort.*

main() {
    let n = Int64.parse(getStdIn().readln().getOrThrow())
    let s = getStdIn().readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    sort(s)
    let w = n + 1
    let dp = Array<Int64>(w * w, { _ => 0 })
    for (len in 2..=n) {
        for (l in 0..=(n - len)) {
            let r = l + len - 1
            let a = dp[(l + 1) * w + r]
            let b = dp[l * w + (r - 1)]
            var m = a
            if (b < a) {
                m = b
            }
            dp[l * w + r] = (s[r] - s[l]) + m
        }
    }
    println(dp[n - 1])
}
