import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var odd = 0
    var even = 0
    for (x in a) {
        if (x % 2 == 0) {
            even++
        } else {
            odd++
        }
    }
    println("${odd / 2 + even / 2}")
}
