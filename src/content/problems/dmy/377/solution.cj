import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let nn = n
    let inf: Int64 = 1000000000
    let dp = Array<Array<Int64>>(nn, { _ => Array<Int64>(nn, { _ => inf }) })
    // 长度为 1 的区间：一条折痕，折一次即为空
    for (i in 0..nn) {
        dp[i][i] = 1
    }
    var len = 2
    while (len <= nn) {
        for (l in 0..(nn - len + 1)) {
            let r = l + len - 1
            var best = inf
            var k = l
            while (k <= r) {
                let L = k - l
                let R = r - k
                // 检查折叠点 k 是否合法：两侧对称位置方向互异
                var ok = true
                var d = 1
                var mn = L
                if (R < L) {
                    mn = R
                }
                while (d <= mn) {
                    if (a[k - d] == a[k + d]) {
                        ok = false
                        break
                    }
                    d = d + 1
                }
                if (ok) {
                    var cand: Int64 = inf
                    if (L <= R) {
                        // 保留右侧 [k+1, r]
                        if (k + 1 <= r) {
                            cand = 1 + dp[k + 1][r]
                        } else {
                            cand = 1
                        }
                    } else {
                        // 保留左侧 [l, k-1]（取反不影响合法性，无需记录）
                        cand = 1 + dp[l][k - 1]
                    }
                    if (cand < best) {
                        best = cand
                    }
                }
                k = k + 1
            }
            dp[l][r] = best
        }
        len = len + 1
    }
    println(dp[0][nn - 1])
}
