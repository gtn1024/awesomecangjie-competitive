import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let x = first[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var q: Int64 = 0
    for (i in 0..n) {
        q = q + a[i]
        q = q - x
        if (q < 0) {
            q = 0
        }
    }
    println(q)
}
