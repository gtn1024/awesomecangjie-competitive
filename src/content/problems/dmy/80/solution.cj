import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let h = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    for (i in 1..n) {
        var pos = -1
        for (j in 0..i) {
            if (h[j] > h[i]) {
                pos = j
                break
            }
        }
        if (pos >= 0) {
            let t = h[i]
            h[i] = h[pos]
            h[pos] = t
        }
    }
    var first = true
    for (x in h) {
        if (!first) {
            print(" ")
        }
        print(x)
        first = false
    }
    println()
}
