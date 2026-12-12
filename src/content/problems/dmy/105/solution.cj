import std.convert.*
import std.env.*
import std.sort.*

main() {
    let reader = getStdIn()
    let nm = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = nm[0]
    let m = nm[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    sort(a)
    sort(b)
    var i = 0
    var j = 0
    var count = 0
    while (i < n && j < m) {
        if (a[i] >= b[j]) {
            i++
            j++
            count++
        } else {
            i++
        }
    }
    println(count)
}
