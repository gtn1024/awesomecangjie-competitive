import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let v = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = v[0]
    let a = v[1]
    let b = v[2]
    var t: Int64 = a + b - n
    if (t < 0) {
        t = 0
    }
    println(a + b - 2 * t)
}
