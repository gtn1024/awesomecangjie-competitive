import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let nm = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = nm[0]
    let m = nm[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let NEG: Int64 = -4000000000000000000
    let dp = Array<Int64>(m + 1, { _ => NEG })
    dp[0] = 0
    var i: Int64 = 0
    while (i < n) {
        var j = m
        while (j >= 1) {
            let cand = dp[j - 1] + j * a[i]
            if (cand > dp[j]) {
                dp[j] = cand
            }
            j -= 1
        }
        i += 1
    }
    println(dp[m])
}
