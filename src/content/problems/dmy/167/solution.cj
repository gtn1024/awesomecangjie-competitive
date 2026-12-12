import std.env.*
import std.convert.*

// P167 [R27G] 山峰
// n 为奇数。偶数位置（山峰）满足 h[i] >= h[i-1] + h[i+1]。
// 记山谷 v_1..v_{m+1}（奇数位置）、山峰 p_1..p_m（偶数位置，m=(n-1)/2），
// 约束 p_j >= v_j + v_{j+1}，且 p_j <= X[2j]。
// DP：状态 (当前山谷值 a, 累计和 s 截断到 H)。
// 转移：选下一个山谷 b 与山峰增量 q（p_j = a + b + q, 0 <= q <= T-a-b），
//   (a, s) -> (b, min(H, s + a + 2b + q))
// 用前缀和技巧把每步转移优化到 O(A*H)。

const MOD: Int64 = 998244353

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let n = Int64.parse(first[0])
    let H = Int64.parse(first[1])
    let X = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    let m = (n - 1) / 2
    let cols = H + 1

    // 山谷位置是 0-based 偶数下标，取其最大值作为数组行数上界
    var Amax: Int64 = 0
    var ii: Int64 = 0
    while (ii < n) {
        if (X[ii] > Amax) {
            Amax = X[ii]
        }
        ii += 2
    }
    let A1 = Amax + 1
    let dpLen = A1 * cols

    var dp = Array<Int64>(dpLen, { _ => 0 })
    var newdp = Array<Int64>(dpLen, { _ => 0 })
    var F = Array<Int64>(dpLen, { _ => 0 })
    let E = Array<Int64>((H + 1) * A1, { _ => 0 })
    let R = Array<Int64>((H + 1) * A1, { _ => 0 })
    var rowsum = Array<Int64>(A1, { _ => 0 })
    var M1 = Array<Int64>(A1, { _ => 0 })
    var R2 = Array<Int64>(A1, { _ => 0 })

    // 初始化：v_1 = a，和为 a（截断到 H）
    var a0: Int64 = 0
    while (a0 <= X[0]) {
        let s0 = if (a0 < H) { a0 } else { H }
        dp[a0 * cols + s0] = 1
        a0 += 1
    }

    var jj: Int64 = 0
    while (jj < m) {
        let T = X[2 * jj + 1]
        let B = X[2 * jj + 2]
        let Acap = X[2 * jj]   // 当前山谷值上界（行 a 的范围）

        // F[a][s] = dp[a][0..s] 前缀和；rowsum[a] = F[a][H]
        var ra: Int64 = 0
        while (ra <= Acap) {
            let base = ra * cols
            var acc: Int64 = 0
            var s: Int64 = 0
            while (s < cols) {
                acc += dp[base + s]
                F[base + s] = acc
                s += 1
            }
            rowsum[ra] = acc
            ra += 1
        }

        // E[d][y] = sum_{a<=y} F_a(d-a)，d in [0, H]，y in [0, Acap]
        var d: Int64 = 0
        while (d <= H) {
            let ebase = d * A1
            var acc2: Int64 = 0
            var ra2: Int64 = 0
            while (ra2 <= Acap) {
                let x = d - ra2
                if (x >= 0) {
                    acc2 += F[ra2 * cols + x]
                }
                E[ebase + ra2] = acc2
                ra2 += 1
            }
            d += 1
        }

        // R[s0][y] = sum_{a<=y} F_a(s0)，s0 in [0, H]
        var s0: Int64 = 0
        while (s0 <= H) {
            let rbase = s0 * A1
            var acc3: Int64 = 0
            var ra3: Int64 = 0
            while (ra3 <= Acap) {
                acc3 += F[ra3 * cols + s0]
                R[rbase + ra3] = acc3
                ra3 += 1
            }
            s0 += 1
        }

        // M1[y] = sum_{a<=y} (T-a+1)*rowsum[a]；R2[y] = sum_{a<=y} rowsum[a]
        var accM: Int64 = 0
        var accR: Int64 = 0
        var ra4: Int64 = 0
        while (ra4 <= Acap) {
            accM += (T - ra4 + 1) * rowsum[ra4]
            accR += rowsum[ra4]
            M1[ra4] = accM
            R2[ra4] = accR
            ra4 += 1
        }

        // 填 newdp
        var b: Int64 = 0
        while (b <= B) {
            let y = T - b
            if (y >= 0) {
                var yc = y
                if (yc > Acap) {
                    yc = Acap
                }
                let totalMass = M1[yc] - b * R2[yc]
                var rowTot: Int64 = 0
                let nbase = b * cols
                if (2 * b < H) {
                    var t: Int64 = 2 * b
                    while (t < H) {
                        let dd = t - 2 * b
                        var v1: Int64 = 0
                        if (dd >= 0) {
                            v1 = E[dd * A1 + yc]
                        }
                        let ss0 = t - b - T - 1
                        var v2: Int64 = 0
                        if (ss0 >= 0) {
                            v2 = R[ss0 * A1 + yc]
                        }
                        let val = v1 - v2
                        newdp[nbase + t] = val % MOD
                        rowTot += val
                        t += 1
                    }
                }
                var vH = totalMass - rowTot
                vH = vH % MOD
                if (vH < 0) {
                    vH += MOD
                }
                newdp[nbase + H] = vH
            }
            b += 1
        }

        let tmp = dp
        dp = newdp
        newdp = tmp
        var k: Int64 = 0
        while (k < dpLen) {
            newdp[k] = 0
            k += 1
        }
        jj += 1
    }

    var ans: Int64 = 0
    var bb: Int64 = 0
    while (bb < A1) {
        ans += dp[bb * cols + H]
        bb += 1
    }
    ans = ans % MOD
    println(ans)
}
