import std.convert.*
import std.console.*
import std.sort.*

main() {
    let reader = Console.stdIn
    let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = line[0]
    let k = line[1]
    let x = line[2]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    sort(a)
    let minA = a[0]
    let maxA = a[n - 1]
    let need = n - k // 至少保留的兔子数
    var lo = Int64(0)
    var hi = Int64(2000000005) // > 10^9
    while (lo < hi) {
        let mid = (lo + hi) / Int64(2)
        if (check(mid, n, k, x, a, minA, maxA, need)) {
            hi = mid
        } else {
            lo = mid + Int64(1)
        }
    }
    println(lo)
}

func check(T: Int64, n: Int64, k: Int64, x: Int64, a: Array<Int64>, minA: Int64, maxA: Int64, need: Int64): Bool {
    // 覆盖可行性：所有兔子必须能被走路 T + 魔法 x 覆盖，range <= 2(T+x)
    if (maxA - minA > Int64(2) * (T + x)) {
        return false
    }
    let covLo = maxA - (T + x)
    let covHi = minA + (T + x)
    // 特判：need <= 0 表示魔法次数足够给所有兔子用，只要覆盖可行即可，
    // 且聚集点 p 取覆盖区间内任意一点都满足（窗口内兔子数 >= 0 恒成立）。
    if (need <= Int64(0)) {
        return covLo <= covHi
    }
    // 枚举左侧删除 l
    var l = Int64(0)
    while (l <= k) {
        if (l > n - Int64(1)) {
            break
        }
        // 保留从下标 l 起，至少 need 个 => j >= l+need-1
        let jmin = l + need - Int64(1)
        if (jmin > n - Int64(1)) {
            l++
            continue
        }
        // 右侧删除 = n-1-j <= k-l => j >= n-1-(k-l)
        var jlo = jmin
        let bound = n - Int64(1) - (k - l)
        if (bound > jlo) {
            jlo = bound
        }
        // jlo < n
        if (jlo <= n - Int64(1)) {
            // 窗口宽度
            if (a[jlo] - a[l] <= Int64(2) * T) {
                // 中心可行区间 [a[jlo]-T, a[l]+T] 与 [covLo,covHi] 相交
                let pLo = a[jlo] - T
                let pHi = a[l] + T
                if (pHi >= covLo && pLo <= covHi) {
                    return true
                }
            }
        }
        l++
    }
    return false
}
