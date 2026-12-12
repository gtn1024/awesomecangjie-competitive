import std.env.*
import std.convert.*

const MOD: Int64 = 998244353

main(): Int64 {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    if (n == 1) {
        println(1)
        return 0
    }
    let p = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ s: String => Int64.parse(s) })
    // t = sign(p_2 - p_1)
    let t: Int64 = if (p[1] > p[0]) { 1 } else { -1 }
    // 状态 (j, s, b)：p_i 位于 s 端（0 左 / 1 右），另一端是 p_j，
    // b = 0 表示 phi_i = +1，b = 1 表示 phi_i = -1
    let size = (n + 1) * 4
    var f = Array<Int64>(size, { _ => 0 })
    var g = Array<Int64>(size, { _ => 0 })
    // i = 2 的初始状态：p_2 放在 p_1 左侧或右侧，phi_2 = -1
    f[1 * 4 + 1] = 1
    f[1 * 4 + 2 + 1] = 1
    var i: Int64 = 2
    while (i < n) {
        let lim = (i + 1) * 4
        var k: Int64 = 0
        while (k < lim) {
            g[k] = 0
            k += 1
        }
        let z = (i - 1) & 1
        let px = p[i]      // p_{i+1}
        let pi = p[i - 1]  // p_i
        var j: Int64 = 1
        while (j < i) {
            let pj = p[j - 1]
            let base = j * 4
            var s: Int64 = 0
            while (s < 2) {
                var b: Int64 = 0
                while (b < 2) {
                    let v = f[base + s * 2 + b]
                    if (v != 0) {
                        // 接在 p_i 所在的一端
                        let w1 = if (b == 1) { -t } else { t }
                        let r1 = if (px > pi) { 1 } else { -1 }
                        if (w1 == r1) {
                            let idx = base + s * 2 + (1 - b)
                            let nv = g[idx] + v
                            g[idx] = if (nv >= MOD) { nv - MOD } else { nv }
                        }
                        // 接在 p_j 所在的一端
                        let bb = b ^ z
                        let w2 = if (bb == 1) { -t } else { t }
                        let r2 = if (px > pj) { 1 } else { -1 }
                        if (w2 == r2) {
                            let idx = i * 4 + (1 - s) * 2 + (bb ^ 1)
                            let nv = g[idx] + v
                            g[idx] = if (nv >= MOD) { nv - MOD } else { nv }
                        }
                    }
                    b += 1
                }
                s += 1
            }
            j += 1
        }
        let tmp = f
        f = g
        g = tmp
        i += 1
    }
    var ans: Int64 = 0
    var j: Int64 = 1
    while (j < n) {
        let base = j * 4
        var k: Int64 = 0
        while (k < 4) {
            ans += f[base + k]
            if (ans >= MOD) {
                ans -= MOD
            }
            k += 1
        }
        j += 1
    }
    println(ans)
    return 0
}
