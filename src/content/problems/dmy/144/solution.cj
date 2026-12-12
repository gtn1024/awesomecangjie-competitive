import std.env.*
import std.convert.*

main(): Int64 {
    let reader = getStdIn()
    let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let n = Int64.parse(parts[0])
    let k = Int64.parse(parts[1])
    let T = 2 * (n - 1)
    let total = k + 1
    let m = total % T
    if (m == 0) {
        println("0")
        return 0
    }
    // g(i): robot1 visits to position i during remainder moments t=0..m-1.
    // Position path over one period: 1,2,...,n,n-1,...,2 (length T).
    // Ascending phase covers positions [1, min(m,n)]; descending phase (m>n)
    // covers interior positions [2n-m, n-1] once more.
    let ascMax = if (m < n) { m } else { n }
    let descLo = 2 * n - m
    var ans: Int64 = 0
    for (i in 1..n + 1) {
        var gi: Int64 = 0
        if (i <= ascMax) {
            gi += 1
        }
        if (i >= 2 && i <= n - 1 && m > n && i >= descLo) {
            gi += 1
        }
        let j = n + 1 - i
        var gj: Int64 = 0
        if (j <= ascMax) {
            gj += 1
        }
        if (j >= 2 && j <= n - 1 && m > n && j >= descLo) {
            gj += 1
        }
        if (((gi + gj) % 2) != 0) {
            ans += 1
        }
    }
    println(ans)
    return 0
}
