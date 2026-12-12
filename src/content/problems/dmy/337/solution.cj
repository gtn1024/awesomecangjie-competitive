import std.convert.*
import std.env.*
import std.sort.*

// 对排序后的 b 二分，返回 b 中严格小于 key 的元素个数（即 lowerBound）。
func countLess(b: Array<Int64>, n: Int64, key: Int64): Int64 {
    var lo = Int64(0)
    var hi = n
    while (lo < hi) {
        let mid = (lo + hi) >> 1
        if (b[mid] < key) {
            lo = mid + 1
        } else {
            hi = mid
        }
    }
    return lo
}

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ t: String => Int64.parse(t) })
    let n = first[0]
    let m = first[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    sort(a)
    sort(b)

    // base = sum(b) - sum(a)，与匹配方式无关
    var sb = Int64(0)
    var sa = Int64(0)
    var i = Int64(0)
    while (i < n) {
        sb += b[i]
        sa += a[i]
        i += 1
    }
    let base = sb - sa

    // 对每个 i，令 Li = b 中严格小于 a[i] 的元素个数。
    // 在偏移 s 下，a[i] 与 b[(i+s) mod n] 配对，断点条件为 b[(i+s) mod n] < a[i]，
    // 即 (i+s) mod n 落在 [0, Li) 内，等价于 s 落在以 (n-i) mod n 为起点、长度 Li 的环形区间。
    // 用环形差分数组统计每个 s 的断点数，取最小值。
    let nn = n
    let diff = Array<Int64>(nn + 1, { _ => 0 })
    i = 0
    while (i < nn) {
        var Li = countLess(b, nn, a[i])
        if (Li > 0) {
            if (Li > nn) {
                Li = nn
            }
            let start = (nn - i) % nn
            let end = start + Li
            if (end <= nn) {
                diff[start] = diff[start] + 1
                diff[end] = diff[end] - 1
            } else {
                diff[start] = diff[start] + 1
                diff[0] = diff[0] + 1
                diff[end - nn] = diff[end - nn] - 1
            }
        }
        i += 1
    }

    var cnt = Int64(0)
    var minBreak = nn
    var s = 0
    while (s < nn) {
        cnt += diff[s]
        if (cnt < minBreak) {
            minBreak = cnt
        }
        s += 1
    }
    println(base + m * minBreak)
}
