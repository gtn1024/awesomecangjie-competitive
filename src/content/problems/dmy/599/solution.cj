import std.env.*
import std.convert.*
import std.sort.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    sort(a, descending: true)
    sort(b, descending: true)
    var j: Int64 = 0
    var leftover: Int64 = -1
    var bad = false
    for (i in 0..n) {
        if (j < n - 1 && b[j] >= a[i]) {
            j += 1
        } else {
            if (leftover != -1) {
                bad = true
                break
            }
            leftover = a[i]
        }
    }
    if (bad) {
        println(-1)
    } else {
        println(leftover)
    }
}
