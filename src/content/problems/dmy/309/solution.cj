import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let v = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = v[0]
    let x = v[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let present = Array<Bool>(Int64(n) + 1, { _ => false })
    for (val in a) {
        present[Int64(val)] = true
    }
    var first = true
    var i = Int64(1)
    while (i <= n) {
        if (!present[i]) {
            if (!first) {
                print(" ")
            }
            print(i)
            first = false
        }
        i++
    }
    println()
}
