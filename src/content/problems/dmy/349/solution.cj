import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let p = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ x: String => Int64.parse(x) })
    let k = p[1]
    let s = reader.readln().getOrThrow()
    for (r in s.runes()) {
        for (i in 0..k) {
            print(r)
        }
    }
    println()
}
