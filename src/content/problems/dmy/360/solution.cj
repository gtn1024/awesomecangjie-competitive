import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let s = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let X = s[0]
    let A = s[1]
    let B = s[2]
    let rest = X - A
    println(1 + (rest + B - 1) / B)
}
