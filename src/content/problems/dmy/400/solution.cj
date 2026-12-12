import std.env.*
import std.convert.*
import std.sort.*

// 树状数组：单点加、前缀和、二分找第 k 个 1 的下标（1-based）
class Fenwick {
    var bit: Array<Int64>
    var n: Int64

    init(n: Int64) {
        this.n = n
        this.bit = Array<Int64>(n + 1, { _ => 0 })
    }

    func add(idx: Int64, delta: Int64) {
        var p = idx
        while (p <= n) {
            bit[p] += delta
            p += p & (-p)
        }
    }

    func sum(idx: Int64): Int64 {
        var p = idx
        var s: Int64 = 0
        while (p > 0) {
            s += bit[p]
            p -= p & (-p)
        }
        return s
    }

    // 返回最小的下标 i，使得前缀和 >= k（保证 k 合法）
    func kth(k0: Int64): Int64 {
        var k = k0
        var pos: Int64 = 0
        var step: Int64 = 1
        while (step * 2 <= n) {
            step *= 2
        }
        while (step > 0) {
            if (pos + step <= n && bit[pos + step] < k) {
                pos += step
                k -= bit[pos]
            }
            step /= 2
        }
        return pos + 1
    }
}

// 升序数组中二分第一个 >= x 的下标
func lowerBound(a: Array<Int64>, x: Int64): Int64 {
    var lo: Int64 = 0
    var hi = a.size
    while (lo < hi) {
        let mid = (lo + hi) / 2
        if (a[mid] < x) {
            lo = mid + 1
        } else {
            hi = mid
        }
    }
    return lo
}

main() {
    let reader = getStdIn()
    let q = Int64.parse(reader.readln().getOrThrow().split(" ", removeEmpty: true)[0])
    let qq = q
    var xs = Array<Int64>(qq, { _ => 0 })
    var i: Int64 = 0
    while (i < qq) {
        xs[i] = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })[0]
        i += 1
    }
    // 离散化所有出现过的位置
    let xs0 = xs
    let sorted = Array<Int64>(qq, { i2 => xs0[i2] })
    sort(sorted)
    var m: Int64 = 0
    var j: Int64 = 0
    while (j < qq) {
        if (j == 0 || sorted[j] != sorted[j - 1]) {
            sorted[m] = sorted[j]
            m += 1
        }
        j += 1
    }
    let disc = sorted[0..m]
    let nn = m
    let fw = Fenwick(nn)
    var total: Int64 = 0
    var ans: Int64 = 0
    i = 0
    while (i < qq) {
        let x = xs[i]
        let idx = lowerBound(disc, x) + 1
        let before = fw.sum(idx - 1)
        let upto = fw.sum(idx)
        if (upto > before) {
            // 点亮 -> 熄灭：去掉 (L,x)、(x,R)，补上 (L,R)
            if (total >= 2) {
                if (before >= 1) {
                    let L = disc[fw.kth(before) - 1]
                    ans -= (x - L - 1) * (x - L - 1)
                }
                if (upto < total) {
                    let R = disc[fw.kth(upto + 1) - 1]
                    ans -= (R - x - 1) * (R - x - 1)
                }
                if (before >= 1 && upto < total) {
                    let L = disc[fw.kth(before) - 1]
                    let R = disc[fw.kth(upto + 1) - 1]
                    ans += (R - L - 1) * (R - L - 1)
                }
            }
            fw.add(idx, -1)
            total -= 1
        } else {
            // 熄灭 -> 点亮：去掉 (L,R)，补上 (L,x)、(x,R)
            if (total >= 1) {
                if (before >= 1) {
                    let L = disc[fw.kth(before) - 1]
                    ans += (x - L - 1) * (x - L - 1)
                }
                if (before < total) {
                    let R = disc[fw.kth(before + 1) - 1]
                    ans += (R - x - 1) * (R - x - 1)
                }
                if (before >= 1 && before < total) {
                    let L = disc[fw.kth(before) - 1]
                    let R = disc[fw.kth(before + 1) - 1]
                    ans -= (R - L - 1) * (R - L - 1)
                }
            }
            fw.add(idx, 1)
            total += 1
        }
        println(ans)
        i += 1
    }
}
