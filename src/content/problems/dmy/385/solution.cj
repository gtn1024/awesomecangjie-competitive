import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let xy = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let x = xy[0]
    let y = xy[1]
    let a = 10 * x + y
    let b = 10 * y + x
    println(if (a > b) { a } else { b })
}
