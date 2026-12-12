// [R30D]路径第K小
// 二分答案 X, 判定是否存在路径使 >=X 的元素个数 >= (N+M-1)-K+1.
// DP: f[i][j] = max(f[i-1][j], f[i][j-1]) + (A[i][j]>=X ? 1 : 0), 一维滚动.

import std.console.*
import std.convert.*

main() {
    let reader = Console.stdIn
    let header = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let n = Int64.parse(header[0])
    let m = Int64.parse(header[1])
    let k = Int64.parse(header[2])

    let a = Array<Array<Int64>>(n, { _ =>
        reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    })

    var lo = Int64(1)
    var hi = Int64(1000000000)
    var ans = Int64(1)
    while (lo <= hi) {
        let mid = (lo + hi) / 2
        if (check(a, n, m, k, mid)) {
            ans = mid
            lo = mid + 1
        } else {
            hi = mid - 1
        }
    }
    println(ans)
}

func check(a: Array<Array<Int64>>, n: Int64, m: Int64, k: Int64, x: Int64): Bool {
    let need = n + m - 1 - k + 1
    let NINF = Int64(-1000000000)
    var prev = Array<Int64>(m, { _ => NINF })
    for (i in 0..n) {
        var cur = Array<Int64>(m, { _ => NINF })
        for (j in 0..m) {
            var best = NINF
            if (i == 0 && j == 0) {
                best = 0
            } else {
                if (i > 0 && prev[j] > best) {
                    best = prev[j]
                }
                if (j > 0 && cur[j - 1] > best) {
                    best = cur[j - 1]
                }
            }
            if (a[i][j] >= x) {
                cur[j] = best + 1
            } else {
                cur[j] = best
            }
        }
        prev = cur
    }
    return prev[m - 1] >= need
}
