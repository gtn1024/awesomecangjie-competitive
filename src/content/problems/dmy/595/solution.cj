import std.env.*
import std.convert.*

func gcd(a: Int64, b: Int64): Int64 {
    var x = a
    var y = b
    while (y != 0) {
        let t = x % y
        x = y
        y = t
    }
    return x
}

main() {
    let reader = getStdIn()
    let p = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ s: String => Int64.parse(s) })
    let n = p[0]
    let m = p[1]
    let k = p[2]
    let g = gcd(n, m)
    let lcm = n / g * m

    // 不超过 x 的、恰好在一张表上的数的个数
    func count(x: Int64): Int64 {
        return x / n + x / m - 2 * (x / lcm)
    }

    var lo: Int64 = 1
    var hi: Int64 = k * (if (n > m) { n } else { m })
    while (lo < hi) {
        let mid = lo + (hi - lo) / 2
        if (count(mid) >= k) {
            hi = mid
        } else {
            lo = mid + 1
        }
    }
    println(lo)
}
