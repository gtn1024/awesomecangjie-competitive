import std.convert.*
import std.env.*

// t^e <= X ?
func powLE(t: Int64, e: Int64, X: Int64): Bool {
    var r: Int64 = 1
    var b = t
    var ee = e
    while (ee > 0) {
        if (ee % 2 == 1) {
            if (r > X / b) {
                return false
            }
            r = r * b
        }
        ee = ee / 2
        if (ee > 0) {
            if (b > X / b) {
                return false
            }
            b = b * b
        }
    }
    return true
}

// max t with t^e <= X, capped at 1e6（a_i <= 1e6，超过 1e6 的阈值等价于 1e6）
func floorRoot(X: Int64, e: Int64): Int64 {
    var lo: Int64 = 1
    var hi: Int64 = 1000000
    while (lo < hi) {
        let mid = (lo + hi + 1) / 2
        if (powLE(mid, e, X)) {
            lo = mid
        } else {
            hi = mid - 1
        }
    }
    return lo
}

main() {
    let MOD: Int64 = 666666666
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let X = Int64.parse(first[1])
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    // thr[e - 2] = floorRoot(X, e)，e in 2..59；floorRoot 关于 e 递减
    var thr = Array<Int64>(58, { _ => 0 })
    for (e in 2..60) {
        thr[e - 2] = floorRoot(X, e)
    }

    // 值域计数（后缀）
    var suf = Array<Int64>(1000001, { _ => 0 })
    for (x in a) {
        suf[x] += 1
    }

    // cnt[k] = 已扫描前缀中值 <= thr[57 - k] 的个数（k 越大阈值越大）
    var cnt = Array<Int64>(58, { _ => 0 })

    var c1: Int64 = 0
    var c2: Int64 = 0
    var c3: Int64 = 0
    var c4: Int64 = 0

    for (aj in a) {
        suf[aj] -= 1
        if (aj <= X) {
            c1 += 1
        }
        if (aj <= 59) {
            c2 = (c2 + cnt[59 - aj]) % MOD
        }
        if (aj == 2) {
            c3 = (c3 + cnt[55] * suf[2]) % MOD
            c3 = (c3 + cnt[51] * suf[3]) % MOD
            c3 = (c3 + cnt[43] * suf[4]) % MOD
            c3 = (c3 + cnt[27] * suf[5]) % MOD
            c4 = (c4 + cnt[43] * (suf[2] * (suf[2] - 1) / 2)) % MOD
        } else if (aj == 3) {
            c3 = (c3 + cnt[50] * suf[2]) % MOD
            c3 = (c3 + cnt[32] * suf[3]) % MOD
        } else if (aj == 4) {
            c3 = (c3 + cnt[43] * suf[2]) % MOD
        } else if (aj == 5) {
            c3 = (c3 + cnt[34] * suf[2]) % MOD
        } else if (aj == 6) {
            c3 = (c3 + cnt[23] * suf[2]) % MOD
        } else if (aj == 7) {
            c3 = (c3 + cnt[10] * suf[2]) % MOD
        }
        // 插入 aj：阈值 >= aj 的计数器 +1
        var k: Int64 = 0
        while (k < 58 && thr[57 - k] < aj) {
            k += 1
        }
        while (k < 58) {
            cnt[k] += 1
            k += 1
        }
    }

    let ans = (c1 + c2 + c3 + c4) % MOD
    println(ans)
}
