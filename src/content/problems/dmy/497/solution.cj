import std.convert.*
import std.env.*

func abs64(x: Int64): Int64 {
    if (x < 0) {
        return -x
    }
    return x
}

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let k = first[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    var okA = true
    var okB = true
    for (i in 1..n) {
        let na = (okA && abs64(a[i] - a[i - 1]) <= k) || (okB && abs64(a[i] - b[i - 1]) <= k)
        let nb = (okA && abs64(b[i] - a[i - 1]) <= k) || (okB && abs64(b[i] - b[i - 1]) <= k)
        okA = na
        okB = nb
    }
    if (okA || okB) {
        println("Yes")
    } else {
        println("No")
    }
}
