import std.convert.*
import std.env.*

func absi(x: Int64): Int64 {
    if (x < 0) {
        return -x
    }
    return x
}

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let occ = Array<Int64>(n, { _ => 0 })
    let emp = Array<Int64>(n, { _ => 0 })
    var k: Int64 = 0
    var m: Int64 = 0
    for (i in 1..=n) {
        if (a[i - 1] == 1) {
            occ[k] = i
            k += 1
        } else {
            emp[m] = i
            m += 1
        }
    }
    let dp = Array<Int64>(m + 1, { _ => 0 })
    for (i in 1..=k) {
        var diag = dp[i - 1]
        for (j in i..=m) {
            let old = dp[j]
            let cand = diag + absi(occ[i - 1] - emp[j - 1])
            if (j == i) {
                dp[j] = cand
            } else if (dp[j - 1] < cand) {
                dp[j] = dp[j - 1]
            } else {
                dp[j] = cand
            }
            diag = old
        }
    }
    println(dp[m])
}
