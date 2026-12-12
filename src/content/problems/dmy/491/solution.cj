import std.env.*
import std.convert.*
import std.sort.*

main() {
    let reader = getStdIn()
    let nm = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = nm[0]
    let m = nm[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    sort(a, descending: true)
    sort(b, descending: true)
    var lo: Int64 = 0
    var hi: Int64 = m
    for (i in 0..n) {
        let x = a[i] / (b[i] + 1)
        if (x > lo) {
            lo = x
        }
        if (b[i] >= 1) {
            let y = a[i] / b[i]
            if (y < hi) {
                hi = y
            }
        }
    }
    var ans = hi - lo
    if (ans < 0) {
        ans = 0
    }
    println(ans)
}
