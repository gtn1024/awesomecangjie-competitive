import std.env.*
import std.convert.*
import std.sort.*

const MOD = 998244353

func bitAdd(bit: Array<Int64>, pos: Int64, delta: Int64, size: Int64) {
    var i = pos
    while (i <= size) {
        bit[i] += delta
        i += i & (-i)
    }
}

func bitSum(bit: Array<Int64>, pos: Int64): Int64 {
    var s: Int64 = 0
    var i = pos
    while (i > 0) {
        s += bit[i]
        i -= i & (-i)
    }
    return s
}

// 在已排序 vals 中找第一个 >= v 的位置（1-based）
func lowerBound(vals: Array<Int64>, v: Int64): Int64 {
    var lo: Int64 = 0
    var hi: Int64 = vals.size
    while (lo < hi) {
        let mid = (lo + hi) / 2
        if (vals[mid] < v) {
            lo = mid + 1
        } else {
            hi = mid
        }
    }
    return lo + 1
}

main() {
    let reader = getStdIn()
    let nx = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let n = nx[0]
    let x = nx[1]
    let nn = n
    let arr = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    var sa = Array<Int64>(nn + 1, { _ => 0 })
    var sb = Array<Int64>(nn + 1, { _ => 0 })
    var accA: Int64 = 0
    var accB: Int64 = 0
    for (i in 1..=nn) {
        let v = arr[i - 1]
        accA += v
        accB += v - x
        sa[i] = accA
        sb[i] = accB
    }
    // 离散化 SB
    var vals = Array<Int64>(nn + 1, { _ => 0 })
    for (i in 0..=nn) {
        vals[i] = sb[i]
    }
    sort(vals)
    var rank = Array<Int64>(nn + 1, { _ => 0 })
    for (i in 0..=nn) {
        rank[i] = lowerBound(vals, sb[i])
    }
    let m = nn + 1
    var cntBit = Array<Int64>(m + 1, { _ => 0 })
    var sumBit = Array<Int64>(m + 1, { _ => 0 })
    var ans: Int64 = 0
    for (r in 1..=nn) {
        let j = r - 1
        bitAdd(cntBit, rank[j], 1, m)
        bitAdd(sumBit, rank[j], sa[j] % MOD, m)
        let c = bitSum(cntBit, rank[r])
        let s = bitSum(sumBit, rank[r])
        ans = (ans + (sa[r] % MOD) * (c % MOD) - s) % MOD
        if (ans < 0) {
            ans += MOD
        }
    }
    println(ans)
}
