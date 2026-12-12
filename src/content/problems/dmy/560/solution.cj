import std.env.*
import std.convert.*

func solve() {
    let n = Int64.parse(getStdIn().readln().getOrThrow())
    let a = getStdIn().readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let m = n + 2
    let d0 = Array<Int64>(m, { _ => 0 })
    let d1 = Array<Int64>(m, { _ => 0 })
    var i = n - 1
    while (i >= 0) {
        var best = a[i] + d1[i + 1]
        if (i + 1 < n) {
            let c = a[i] + a[i + 1] + d1[i + 2]
            if (c < best) {
                best = c
            }
        }
        d0[i] = best
        d1[i] = if (d0[i + 1] < d0[i + 2]) { d0[i + 1] } else { d0[i + 2] }
        i -= 1
    }
    println(d0[0])
}

main() {
    let t = Int64.parse(getStdIn().readln().getOrThrow())
    var k = 0
    while (k < t) {
        solve()
        k += 1
    }
}
