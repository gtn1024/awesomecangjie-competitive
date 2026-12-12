import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let n = Int64.parse(parts[0])
    let m = Int64.parse(parts[1])
    let a = parts[2]

    var i = m
    while (i < n) {
        print("0")
        i += 1
    }
    println(a)
}
