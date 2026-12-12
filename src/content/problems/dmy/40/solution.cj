import std.convert.*
import std.env.*
import std.sort.*

main() {
    let reader = getStdIn()
    let l1 = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let n = l1[0]
    let m = l1[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    sort(a)
    let ptr = Array<Int64>(m, { _ => 0 })
    let total = n * m
    let vals = Array<Int64>(total, { _ => 0 })
    let poss = Array<Int64>(total, { _ => 0 })
    // m 路归并：第 j 路为 a[i] + b[j]（a 已排序，每路递增）
    for (t in 0..total) {
        var bi: Int64 = -1
        var bv: Int64 = 0
        for (j in 0..m) {
            if (ptr[j] < n) {
                let cv = a[ptr[j]] + b[j]
                if (bi == -1 || cv < bv) {
                    bi = j
                    bv = cv
                }
            }
        }
        vals[t] = bv
        poss[t] = ptr[bi]
        ptr[bi] += 1
    }
    // 双指针：窗口覆盖所有位置时收缩左端，记录窗口极差
    let cnt = Array<Int64>(n, { _ => 0 })
    var covered: Int64 = 0
    var l: Int64 = 0
    var ans: Int64 = 4000000000000000000
    for (r in 0..total) {
        let p = poss[r]
        if (cnt[p] == 0) {
            covered += 1
        }
        cnt[p] += 1
        while (cnt[poss[l]] > 1) {
            cnt[poss[l]] -= 1
            l += 1
        }
        if (covered == n) {
            let diff = vals[r] - vals[l]
            if (diff < ans) {
                ans = diff
            }
        }
    }
    println(ans)
}
