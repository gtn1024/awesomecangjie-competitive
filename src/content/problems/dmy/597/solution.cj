import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let h = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var prev: Int64 = 0
    var ok = true
    for (i in 0..n) {
        if (h[i] - 1 >= prev) {
            prev = h[i] - 1
        } else if (h[i] >= prev) {
            prev = h[i]
        } else {
            ok = false
            break
        }
    }
    if (ok) {
        println("Yes")
    } else {
        println("No")
    }
}
