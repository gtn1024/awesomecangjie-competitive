import std.env.*
import std.convert.*
import std.sort.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let n = first[0]
    let m = first[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    sort(a, descending: true)
    let mm = m
    var ans: Int64 = a[0] * a[2 * mm - 1]
    var i = 1
    while (i < mm) {
        let prod = a[i] * a[2 * mm - 1 - i]
        if (prod < ans) {
            ans = prod
        }
        i = i + 1
    }
    println(ans)
}
