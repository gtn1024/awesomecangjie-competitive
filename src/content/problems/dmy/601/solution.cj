import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow().toArray()
    var totalR: Int64 = 0
    for (i in 0..n) {
        if (s[i] == b'R') {
            totalR += 1
        }
    }
    var wPrefix: Int64 = 0
    var ans = totalR
    if (n - totalR < ans) {
        ans = n - totalR
    }
    for (k in 1..=n) {
        if (s[k - 1] == b'W') {
            wPrefix += 1
        }
        let rPrefix = k - wPrefix
        let bSuffix = totalR - rPrefix
        var cost = wPrefix
        if (bSuffix > cost) {
            cost = bSuffix
        }
        if (cost < ans) {
            ans = cost
        }
    }
    println(ans)
}
