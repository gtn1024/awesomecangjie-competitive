import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let m = n * 2
    var total: Int64 = 0
    for (i in 0..m) {
        total += a[i]
    }
    // 滑动窗口大小为 n，初始窗口为 a[0..n-1]
    var sum1: Int64 = 0
    for (i in 0..n) {
        sum1 += a[i]
    }
    var ans: Int64 = sum1 ^ (total - sum1)
    var s: Int64 = 1
    while (s < m) {
        // 起点为 s 的窗口：减去 a[s-1]，加上 a[(s+n-1) mod m]
        let outIdx = s - 1
        let inIdx = (s + n - 1) % m
        sum1 = sum1 - a[outIdx] + a[inIdx]
        let cur = sum1 ^ (total - sum1)
        if (cur > ans) {
            ans = cur
        }
        s++
    }
    println(ans)
}
