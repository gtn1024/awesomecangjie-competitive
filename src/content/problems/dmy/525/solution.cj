import std.env.*
import std.convert.*
import std.sort.*

main() {
    let reader = getStdIn()
    let head = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let k = Int64.parse(head[1])
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    sort(a, descending: true)
    var r = k
    for (x in a) {
        let half = r / 2
        if (x < half) {
            r -= x
        } else {
            r -= half
        }
        if (r <= 1) {
            break
        }
    }
    println(k - r)
}
