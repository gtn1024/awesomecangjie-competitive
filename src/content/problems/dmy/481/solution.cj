import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let x = first[1]
    let s = reader.readln().getOrThrow()
    let xi = Int64(x)
    let ni = Int64(n)
    println(s[0..(xi - 1)] + s[xi..ni])
}
