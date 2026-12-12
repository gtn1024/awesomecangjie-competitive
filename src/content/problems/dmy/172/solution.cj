import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow()

    // diffArr: 差分数组，统计每个位置被多少个「好」子串覆盖（得到 g0[i]）
    let diffArr = Array<Int64>(n + 1, { _ => 0 })
    // g1[i*26+c]：把 S[i] 改成字母 c 后，由「坏」变「好」且包含 i 的子串个数
    let g1 = Array<Int64>(n * 26, { _ => 0 })
    let diff = Array<Int64>(26, { _ => 0 })
    var goodTotal: Int64 = 0

    // 按中间缝 g 枚举所有偶数长子串：左半 [g-k, g-1]，右半 [g, g+k-1]
    var g: Int64 = 1
    while (g < n) {
        for (t in 0..26) {
            diff[t] = 0
        }
        var k: Int64 = 1
        while (g - k >= 0 && g + k - 1 < n) {
            let l = g - k
            let r = g + k - 1
            let ai = Int64(s[l]) - 97
            let bi = Int64(s[r]) - 97
            diff[ai] += 1
            diff[bi] -= 1

            var nz = 0
            var x: Int64 = -1
            var y: Int64 = -1
            for (t in 0..26) {
                if (diff[t] != 0) {
                    nz += 1
                    if (diff[t] == 1) {
                        x = t
                    } else if (diff[t] == -1) {
                        y = t
                    }
                }
            }
            if (nz == 0) {
                // 好子串：覆盖 [l, r]
                diffArr[l] += 1
                diffArr[r + 1] -= 1
                goodTotal += 1
            } else if (nz == 2 && x >= 0 && y >= 0) {
                // 差为 e_x - e_y：左半改 x->y，或右半改 y->x
                var i: Int64 = l
                while (i < g) {
                    if (Int64(s[i]) - 97 == x) {
                        g1[i * 26 + y] += 1
                    }
                    i += 1
                }
                i = g
                while (i <= r) {
                    if (Int64(s[i]) - 97 == y) {
                        g1[i * 26 + x] += 1
                    }
                    i += 1
                }
            }
            k += 1
        }
        g += 1
    }

    // 前缀和得到 g0[i]
    let g0 = Array<Int64>(n, { _ => 0 })
    var acc: Int64 = 0
    for (i in 0..n) {
        acc += diffArr[i]
        if (i < n) {
            g0[i] = acc
        }
    }

    // f(i) = G - g0[i] + max(g0[i], max_{c != S[i]} g1[i][c])
    for (i in 0..n) {
        let si = Int64(s[i]) - 97
        var best = g0[i]
        for (c in 0..26) {
            if (c != si) {
                let v = g1[i * 26 + c]
                if (v > best) {
                    best = v
                }
            }
        }
        let ans = goodTotal - g0[i] + best
        if (i > 0) {
            print(" ")
        }
        print(ans)
    }
    println()
}
