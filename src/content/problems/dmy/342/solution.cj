import std.env.*
import std.convert.*
import std.sort.*

main(): Int64 {
    let reader = getStdIn()
    let head = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = head[0]
    let x = head[1]
    var w = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        w[i] = line[0] * line[1]
    }
    sort(w, descending: true)
    var sum: Int64 = 0
    for (i in 0..n) {
        sum += w[i]
        if (sum > x) {
            println((i + 1).toString())
            return 0
        }
    }
    println("-1")
    return 0
}
