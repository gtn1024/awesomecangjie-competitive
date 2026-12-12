import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let v = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let p1 = v[0]
    let p2 = v[1]
    let p3 = v[2]
    let p4 = v[3]
    println(p1 - p2 - p3 + p4)
}
