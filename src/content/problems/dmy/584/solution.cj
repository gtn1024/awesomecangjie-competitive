import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let q = first[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    for (_ in 0..q) {
        let k = Int64.parse(reader.readln().getOrThrow())
        // 找最小的 i（0 开始），使得 a[i] - (i + 1) >= k
        var lo: Int64 = 0
        var hi: Int64 = n // hi = n 表示所有 a[i] - (i+1) < k
        while (lo < hi) {
            let mid = lo + (hi - lo) / 2
            if (a[mid] - (mid + 1) >= k) {
                hi = mid
            } else {
                lo = mid + 1
            }
        }
        // 缺失数 = k + 已写下且 <= 答案的个数 = k + lo
        println(k + lo)
    }
}
