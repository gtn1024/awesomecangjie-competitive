import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let x = first[1]
    var dp = Array<Bool>(x + 1, { _ => false })
    dp[0] = true
    var i: Int64 = 0
    while (i < n) {
        let ab = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let a = ab[0]
        let b = ab[1]
        let ndp = Array<Bool>(x + 1, { _ => false })
        var s: Int64 = 0
        while (s <= x) {
            if (dp[s]) {
                if (s + a <= x) {
                    ndp[s + a] = true
                }
                if (s + b <= x) {
                    ndp[s + b] = true
                }
            }
            s += 1
        }
        dp = ndp
        i += 1
    }
    if (dp[x]) {
        println("Yes")
    } else {
        println("No")
    }
}
