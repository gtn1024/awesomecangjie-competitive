import std.env.*
import std.convert.*
import std.math.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let h = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var prev2: Int64 = 0
    var prev1: Int64 = abs(h[1] - h[0])
    var i: Int64 = 2
    while (i < n) {
        let c1 = prev1 + abs(h[i] - h[i - 1])
        let c2 = prev2 + abs(h[i] - h[i - 2])
        if (c1 < c2) {
            prev2 = prev1
            prev1 = c1
        } else {
            prev2 = prev1
            prev1 = c2
        }
        i += 1
    }
    println(prev1)
}
