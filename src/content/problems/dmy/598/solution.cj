import std.env.*
import std.convert.*

func solve(): Unit {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var ans: Int64 = 0
    var cur: Int64 = a[0]
    for (i in 1..n) {
        if ((a[i] > 0) != (cur > 0)) {
            ans += cur
            cur = a[i]
        } else if (a[i] > cur) {
            cur = a[i]
        }
    }
    ans += cur
    println(ans)
}

main() {
    let t = Int64.parse(getStdIn().readln().getOrThrow())
    for (_ in 0..t) {
        solve()
    }
}
