import std.env.*
import std.convert.*
import std.sort.*

func solve(): Unit {
    let reader = getStdIn()
    let params = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = params[0]
    let l = params[1]
    let r = params[2]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    sort(a)
    var ans: Int64 = 0
    for (i in 0..n) {
        // 双指针统计 a[i] + a[j] ∈ [l, r]（j > i）
        var lo = n
        var hi = n
        // 二分找最大 j 使 a[i] + a[j] <= r
        var j1 = i + 1
        var j2 = n
        while (j1 < j2) {
            let mid = (j1 + j2) / 2
            if (a[i] + a[mid] <= r) {
                j1 = mid + 1
            } else {
                j2 = mid
            }
        }
        hi = j1
        j1 = i + 1
        j2 = n
        while (j1 < j2) {
            let mid = (j1 + j2) / 2
            if (a[i] + a[mid] < l) {
                j1 = mid + 1
            } else {
                j2 = mid
            }
        }
        lo = j1
        if (hi > lo) {
            ans += hi - lo
        }
    }
    println(ans)
}

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        solve()
    }
}
