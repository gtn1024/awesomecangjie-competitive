import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let xy = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let d = xy[1] - xy[0]
    println((5 * d + 1) / 2)
}
