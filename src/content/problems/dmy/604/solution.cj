import std.env.*
import std.convert.*
import std.sort.*

main() {
    let reader = getStdIn()
    let nm = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = nm[0]
    let m = nm[1]
    let xs = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    sort(xs)
    if (n >= m) {
        println(0)
    } else {
        var gaps = Array<Int64>(m - 1, { i => xs[i + 1] - xs[i] })
        sort(gaps, descending: true)
        var ans = xs[m - 1] - xs[0]
        for (i in 0..(n - 1)) {
            ans -= gaps[i]
        }
        println(ans)
    }
}
