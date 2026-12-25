import std.env.*
import std.io.*
import std.convert.*

main() {
    let reader = StringReader(getStdIn())
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let x = first[1]
    let y = first[2]
    let z = first[3]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var total: Int64 = 0
    var cnt: Int64 = 0
    for (v in a) {
        let cur = if (v < x) { v + y } else { v }
        total += cur
        if (cur >= z) {
            cnt += 1
        }
    }
    println("${total} ${cnt}")
}
