import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let n = Int64.parse(first[0])
    let x = Int64.parse(first[1])
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var ans: Int64 = 0
    for (i in 1..n) {
        if (a[i - 1] + a[i] > x) {
            var d = a[i - 1] + a[i] - x
            let e = if (d < a[i]) { d } else { a[i] }
            a[i] -= e
            d -= e
            ans += e
            if (d > 0) {
                a[i - 1] -= d
                ans += d
            }
        }
    }
    println(ans)
}
