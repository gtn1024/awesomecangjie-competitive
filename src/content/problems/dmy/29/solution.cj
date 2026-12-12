import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    var total: Int64 = 0
    var l: Int64 = 1
    while (l <= n) {
        let q = n / l
        let r = n / q
        total += q * (l + r) * (r - l + 1) / 2
        l = r + 1
    }
    println(n * n - total)
}
