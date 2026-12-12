import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let k = Int64.parse(reader.readln().getOrThrow())
    var ans: Int64 = 0
    var cur: Int64 = 1
    var d: Int64 = 1
    var sq: Int64 = 1
    while (d <= k) {
        ans += cur
        if (d == sq * sq) {
            cur += 1
            sq += 1
        }
        d += 1
    }
    println(ans)
}
