import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let h = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var ans: Int64 = 0
    var prev: Int64 = 0
    for (i in 0..n) {
        if (h[i] > prev) {
            ans += h[i] - prev
        }
        prev = h[i]
    }
    println(ans)
}
