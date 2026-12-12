import std.env.*
import std.convert.*

func prefix(n: Int64, k: Int64): Int64 {
    if (n <= k) {
        return n * (n + 1) / 2
    }
    let m = n - k
    return k * (k + 1) / 2 + m * k - m * (m + 1) / 2
}

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let k = Int64.parse(line[0])
        let x = Int64.parse(line[1])
        if (x > k * k) {
            println(2 * k - 1)
            continue
        }
        var lo: Int64 = 1
        var hi: Int64 = 2 * k - 1
        while (lo < hi) {
            let mid = (lo + hi) / 2
            if (prefix(mid, k) >= x) {
                hi = mid
            } else {
                lo = mid + 1
            }
        }
        println(lo)
    }
}
