import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = line[0]
    let m = line[1]
    let k = line[2]
    let P = line[3]

    // pow2[i] = 2^i mod P
    var pow2 = Array<Int64>(n + 1, { _ => 0 })
    pow2[0] = 1 % P
    for (i in 1..=n) {
        pow2[i] = (pow2[i - 1] * 2) % P
    }

    // g[c] = sum_{t=0}^{min(k,c)} C(c,t) * 2^t (mod P)，用滚动帕斯卡行计算
    var row = Array<Int64>(n + 1, { _ => 0 })
    var g = Array<Int64>(n + 1, { _ => 0 })
    row[0] = 1 % P
    g[0] = 1 % P
    var c: Int64 = 1
    while (c <= n) {
        var t = c
        while (t >= 1) {
            row[t] = (row[t] + row[t - 1]) % P
            t = t - 1
        }
        var lim = k
        if (lim > c) {
            lim = c
        }
        var s: Int64 = 0
        var j: Int64 = 0
        while (j <= lim) {
            s = (s + row[j] * pow2[j]) % P
            j = j + 1
        }
        g[c] = s
        c = c + 1
    }

    // total = 2^n * sum_{t<=k} C(n,t) mod P
    var sRow: Int64 = 0
    var j: Int64 = 0
    while (j <= k) {
        sRow = (sRow + row[j]) % P
        j = j + 1
    }
    let total = pow2[n] * sRow % P

    // 按 0/1 游程结构 DP（1 表示被覆盖），统计不存在连续 m 个 1 的覆盖串数量（模 P）
    // accO[o] = 已处理完的、以 1 游程结尾、含 o 个 1 的串数
    var accO = Array<Int64>(n + 1, { _ => 0 })
    var Ocur = Array<Int64>(n + 1, { _ => 0 })
    var bad: Int64 = 0
    var d: Int64 = 0
    while (d <= n) {
        var W: Int64 = 0
        var o: Int64 = 1
        while (o <= n - d) {
            var zPrev = accO[o - 1]
            if (o - 1 == 0 && d >= 1) {
                zPrev = (zPrev + 1) % P
            }
            W = (W + zPrev) % P
            if (o - m >= 0) {
                var zOut = accO[o - m]
                if (o - m == 0 && d >= 1) {
                    zOut = (zOut + 1) % P
                }
                W = (W - zOut) % P
                if (W < 0) {
                    W = W + P
                }
            }
            var Od = W
            if (d == 0 && o <= m - 1) {
                Od = (Od + 1) % P
            }
            Ocur[o] = Od
            if (o == n - d) {
                var Zd = accO[o]
                if (o == 0 && d >= 1) {
                    Zd = (Zd + 1) % P
                }
                let cnt = (Zd + Od) % P
                bad = (bad + cnt * g[o]) % P
            }
            o = o + 1
        }
        if (d == n) {
            // 全 0 串
            bad = (bad + g[0]) % P
        }
        var oo: Int64 = 1
        while (oo <= n - d) {
            accO[oo] = (accO[oo] + Ocur[oo]) % P
            oo = oo + 1
        }
        d = d + 1
    }

    var ans = (total - bad) % P
    if (ans < 0) {
        ans = ans + P
    }
    println(ans)
}
