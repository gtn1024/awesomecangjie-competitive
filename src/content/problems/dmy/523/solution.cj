import std.env.*
import std.convert.*

main() {
    let a = getStdIn().readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let w = a[0]
    let p = a[1]
    let s = a[2]
    let d = p - s
    println((w + d - 1) / d)
}
