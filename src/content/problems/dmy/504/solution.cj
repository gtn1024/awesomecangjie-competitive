import std.env.*
import std.convert.*

func solve(reader: ConsoleReader): Unit {
    let n = Int64.parse(reader.readln().getOrThrow())
    let nn = n
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({
        p: String => Int64.parse(p)
    })
    let dp = Array<Int64>(nn + 1, { _ => 0 })
    var best: Int64 = 0
    var i: Int64 = nn
    while (i >= 1) {
        var v = a[i - 1]
        let j = i + a[i - 1]
        if (j <= nn) {
            v += dp[j]
        }
        dp[i] = v
        if (v > best) {
            best = v
        }
        i -= 1
    }
    println(best)
}

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    var k: Int64 = 0
    while (k < t) {
        solve(reader)
        k += 1
    }
}
