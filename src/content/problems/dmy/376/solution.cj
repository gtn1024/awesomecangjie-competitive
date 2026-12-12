import std.convert.*
import std.env.*

// 判定 mid 天内能否吃完 x 片 A 和 y 片 B。
// 每天每种药最多吃一片；任意连续 u 天中最多 v 天同时吃两种。
// 在 mid 天内，能够同时吃两种的天数上界为：
//   bothMax = floor(mid / u) * v + min(mid mod u, v)
// 设实际双吃天数为 d，则单吃天数为 (mid - d)，需满足：
//   A 消耗：d <= x，B 消耗：d <= y；
//   剩余 A = x - d，剩余 B = y - d 需在单吃天数内吃完： (x-d) + (y-d) <= mid - d，
//   即 x + y - d <= mid。
// 为让总天数最小，取 d 尽量大： d = min(x, y, bothMax)。
// 于是 mid 天可行当且仅当：x + y - min(x, y, bothMax) <= mid。
func check(mid: Int64, x: Int64, y: Int64, u: Int64, v: Int64): Bool {
    let q: Int64 = mid / u
    let r: Int64 = mid % u
    let rem: Int64 = (if (r < v) { r } else { v })
    let bothMax: Int64 = q * v + rem

    var d: Int64 = bothMax
    if (d > x) {
        d = x
    }
    if (d > y) {
        d = y
    }
    return x + y - d <= mid
}

main() {
    let line: String = getStdIn().readln().getOrThrow()
    let parts: Array<String> = line.split(" ", removeEmpty: true)
    let x: Int64 = Int64.parse(parts[0])
    let y: Int64 = Int64.parse(parts[1])
    let u: Int64 = Int64.parse(parts[2])
    let v: Int64 = Int64.parse(parts[3])

    // 二分天数。上界取 x + y（每天最多吃一片，完全单吃）。
    var lo: Int64 = 0
    var hi: Int64 = x + y
    while (lo < hi) {
        let mid: Int64 = (lo + hi) / 2
        if (check(mid, x, y, u, v)) {
            hi = mid
        } else {
            lo = mid + 1
        }
    }
    println("${lo}")
}
