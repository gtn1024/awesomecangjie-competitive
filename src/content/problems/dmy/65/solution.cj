import std.convert.*
import std.env.*
import std.collection.*

let MOD: Int64 = 998244353

main() {
    let reader = getStdIn()
    let q = Int64.parse(reader.readln().getOrThrow())
    // 读入所有询问
    let lines = ArrayList<Array<String>>()
    var maxn = 0
    for (_ in 0..q) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        lines.add(parts)
        let rl = parts[1].size
        if (rl > maxn) {
            maxn = rl
        }
        let ll = parts[0].size
        if (ll > maxn) {
            maxn = ll
        }
    }
    // 预处理 f[i][j][k]: 长度 i、最高位(从低到高第 i 位)为 j 的第 k 类波浪序列数
    // k=0 -> pattern1 (X_1 > X_2 < X_3 > ...), k=1 -> pattern2
    // 扁平数组: idx = i*20 + j*2 + k, i 范围 0..maxn
    let N = maxn
    let fsize = (N + 1) * 20
    let f = Array<Int64>(fsize, { _ => 0 })
    var j = 0
    while (j <= 9) {
        f[1 * 20 + j * 2 + 0] = 1
        f[1 * 20 + j * 2 + 1] = 1
        j += 1
    }
    var i = 2
    while (i <= N) {
        var Y = 0
        while (Y <= 9) {
            var Z = 0
            while (Z <= 9) {
                // pair (i-1, i)
                // pattern1: (i-1) even -> Y>Z ; (i-1) odd -> Y<Z
                // pattern2: reverse
                if (((i - 1) % 2) == 0) {
                    if (Y > Z) {
                        f[i * 20 + Y * 2 + 0] = (f[i * 20 + Y * 2 + 0] + f[(i - 1) * 20 + Z * 2 + 0]) % MOD
                    }
                    if (Y < Z) {
                        f[i * 20 + Y * 2 + 1] = (f[i * 20 + Y * 2 + 1] + f[(i - 1) * 20 + Z * 2 + 1]) % MOD
                    }
                } else {
                    if (Y < Z) {
                        f[i * 20 + Y * 2 + 0] = (f[i * 20 + Y * 2 + 0] + f[(i - 1) * 20 + Z * 2 + 0]) % MOD
                    }
                    if (Y > Z) {
                        f[i * 20 + Y * 2 + 1] = (f[i * 20 + Y * 2 + 1] + f[(i - 1) * 20 + Z * 2 + 1]) % MOD
                    }
                }
                Z += 1
            }
            Y += 1
        }
        i += 1
    }
    // preG[m] = 长度恰为 m 的波浪数个数的前缀和 (G1[1]=9 即 1..9)
    let preG = Array<Int64>(N + 1, { _ => 0 })
    preG[1] = 9
    i = 2
    while (i <= N) {
        var sgm: Int64 = 0
        j = 1
        while (j <= 9) {
            sgm = (sgm + f[i * 20 + j * 2 + 0] + f[i * 20 + j * 2 + 1]) % MOD
            j += 1
        }
        preG[i] = (preG[i - 1] + sgm) % MOD
        i += 1
    }
    // isWave(s): 判断数字字符串(字节数组, 高位在前)是否为波浪数
    let isWave = { s: Array<UInt8> =>
        let n = s.size
        // dv(p) = 从低到高第 p 位的数字值 = s[n-p] - '0'
        let dv = { p: Int64 => Int64(s[n - p]) - 48 }
        var t1 = true
        var t2 = true
        var ii = 2
        while (ii <= n) {
            if ((ii % 2) == 0) {
                let a = dv(ii - 1)
                let b = dv(ii)
                if (a <= b) {
                    t1 = false
                }
                if (a >= b) {
                    t2 = false
                }
                if (ii < n) {
                    let c = dv(ii + 1)
                    if (b >= c) {
                        t1 = false
                    }
                    if (b <= c) {
                        t2 = false
                    }
                }
            }
            ii += 1
        }
        t1 || t2
    }
    // countUpto(s): [1, X] 中波浪数个数, X = s (字节数组, 高位在前)
    let countUpto = { s: Array<UInt8> =>
        let n = s.size
        // 一位数: 1..X 全是波浪数, 直接返回数值 (X="0" 时返回 0)
        if (n == 1) {
            Int64(s[0]) - 48
        } else {
        var ans: Int64 = 0
        // 长度 < n 的波浪数
        if (n - 1 >= 0) {
            ans = preG[n - 1]
        }
        // X 本身
        if (isWave(s)) {
            ans = (ans + 1) % MOD
        }
        // 长度 == n 且 < X
        let dv = { p: Int64 => Int64(s[n - p]) - 48 }
        var fixedOk1 = true
        var fixedOk2 = true
        var L = n
        while (L >= 1) {
            let dL = dv(L)
            let hasPrev = L < n
            var prev: Int64 = 0
            if (hasPrev) {
                prev = dv(L + 1)
            }
            var Y = 0
            while (Y < dL) {
                if (L == n && Y == 0) {
                    Y += 1
                    continue
                }
                // pattern1
                var ok1 = fixedOk1
                if (hasPrev) {
                    if ((L % 2) == 0) {
                        if (prev <= Y) {
                            ok1 = false
                        }
                    } else {
                        if (prev >= Y) {
                            ok1 = false
                        }
                    }
                }
                if (ok1) {
                    ans = (ans + f[L * 20 + Y * 2 + 0]) % MOD
                }
                // pattern2
                var ok2 = fixedOk2
                if (hasPrev) {
                    if ((L % 2) == 0) {
                        if (prev >= Y) {
                            ok2 = false
                        }
                    } else {
                        if (prev <= Y) {
                            ok2 = false
                        }
                    }
                }
                if (ok2) {
                    ans = (ans + f[L * 20 + Y * 2 + 1]) % MOD
                }
                Y += 1
            }
            // 更新 fixedOk: 固定部分加入位置 L = dL
            if (hasPrev) {
                if ((L % 2) == 0) {
                    if (prev <= dL) {
                        fixedOk1 = false
                    }
                    if (prev >= dL) {
                        fixedOk2 = false
                    }
                } else {
                    if (prev >= dL) {
                        fixedOk1 = false
                    }
                    if (prev <= dL) {
                        fixedOk2 = false
                    }
                }
            }
            L -= 1
        }
        ans
        }
    }
    // decStr(s): 大数减 1, 返回新的字节数组
    let decStr = { s: Array<UInt8> =>
        let m = s.size
        let digs = Array<Int64>(m, { k => Int64(s[k]) - 48 })
        var idx = m - 1
        while (idx >= 0 && digs[idx] == 0) {
            digs[idx] = 9
            idx -= 1
        }
        digs[idx] = digs[idx] - 1
        var k = 0
        while (k < m - 1 && digs[k] == 0) {
            k += 1
        }
        let len = m - k
        let kk = k
        Array<UInt8>(len, { t => UInt8(digs[kk + t] + 48) })
    }
    // 处理每个询问
    for (parts in lines) {
        let Lstr = parts[0].toArray()
        let Rstr = parts[1].toArray()
        let cR = countUpto(Rstr)
        let Lm1 = decStr(Lstr)
        let cL = countUpto(Lm1)
        var ans = (cR - cL) % MOD
        if (ans < 0) {
            ans = ans + MOD
        }
        println(ans)
    }
}
