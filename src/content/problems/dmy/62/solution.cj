import std.env.*
import std.convert.*
import std.sort.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let b = Array<Int64>(n, { i => a[i] })
    sort(b)
    let m3 = b[2]
    var first = true
    for (x in a) {
        if (x <= m3) {
            if (!first) {
                print(" ")
            }
            print(x)
            first = false
        }
    }
    println()
}
