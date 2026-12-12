import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let c = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let n = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    println(c[0] * n[0] + c[1] * n[1] + c[2] * n[2])
}
