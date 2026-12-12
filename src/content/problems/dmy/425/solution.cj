import std.collection.*
import std.convert.*
import std.env.*
import std.sort.*

class Fenwick {
    let n: Int64
    var cnt: Array<Int64>
    var sm: Array<Int64>

    init(n: Int64) {
        this.n = n
        this.cnt = Array<Int64>(n + 1, { _ => 0 })
        this.sm = Array<Int64>(n + 1, { _ => 0 })
    }

    func add(i0: Int64, s: Int64): Unit {
        var i = i0
        while (i <= n) {
            cnt[i] += 1
            sm[i] += s
            i += i & (-i)
        }
    }

    func countPref(i0: Int64): Int64 {
        var i = i0
        var r: Int64 = 0
        while (i > 0) {
            r += cnt[i]
            i -= i & (-i)
        }
        return r
    }

    func sumPref(i0: Int64): Int64 {
        var i = i0
        var r: Int64 = 0
        while (i > 0) {
            r += sm[i]
            i -= i & (-i)
        }
        return r
    }

    // 最小的下标 idx（1 起），使得前缀计数 >= r
    func kth(r0: Int64): Int64 {
        var r = r0
        var idx: Int64 = 0
        var bit: Int64 = 1
        while (bit * 2 <= n) {
            bit *= 2
        }
        while (bit > 0) {
            let nxt = idx + bit
            if (nxt <= n && cnt[nxt] < r) {
                idx = nxt
                r -= cnt[nxt]
            }
            bit = bit / 2
        }
        return idx + 1
    }
}

func bsearch(a: ArrayList<Int64>, x: Int64): Int64 {
    var lo: Int64 = 0
    var hi: Int64 = a.size - 1
    while (lo <= hi) {
        let mid = (lo + hi) / 2
        let v = a[mid]
        if (v == x) {
            return mid
        }
        if (v < x) {
            lo = mid + 1
        } else {
            hi = mid - 1
        }
    }
    return -1
}

func solve(): Unit {
    let reader = getStdIn()
    let line1 = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = line1[0]
    let HP = line1[1]
    let hp = line1[2]
    let D = line1[3]
    let S = line1[4]
    let T = (HP + S - 1) / S

    let uArr = Array<Int64>(n, { _ => 0 })
    let vArr = Array<Int64>(n, { _ => 0 })
    let kArr = Array<Int64>(n, { _ => 0 })
    let wArr = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) {
        let l = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        uArr[i] = l[0]
        vArr[i] = l[1]
        kArr[i] = l[2]
        wArr[i] = l[3]
    }

    let upArr = Array<Int64>(n, { _ => 0 })
    let zArr = Array<Int64>(n, { _ => 0 })
    let baseArr = Array<Int64>(n, { _ => 0 })
    let epsArr = Array<Int64>(n, { _ => 0 }) // 0 表示该回合无部分边际值；eps 恒 >= 1
    let epsList = ArrayList<Int64>()
    for (i in 0..n) {
        let u = uArr[i]
        let v = vArr[i]
        let k = kArr[i]
        let w = wArr[i]
        let up = min(u, k)
        let a = (w + D - 1) / D
        let base = max(w - D * min(v, k), 0)
        let z = max(0, min(up, k - min(v, a)))
        upArr[i] = up
        zArr[i] = z
        baseArr[i] = base
        if (a <= v && k >= a && up >= k - a + 1) {
            let eps = w - D * (a - 1)
            epsArr[i] = eps
            epsList.add(eps)
        }
    }

    sort(epsList)
    let vals = ArrayList<Int64>()
    for (e in epsList) {
        if (vals.size == 0 || vals[vals.size - 1] != e) {
            vals.add(e)
        }
    }
    let fw = Fenwick(vals.size)
    let CLAMP: Int64 = 1000000000000000000
    var baseSum: Int64 = 0
    var U: Int64 = 0
    var F: Int64 = 0
    var p: Int64 = 0
    var sumEps: Int64 = 0
    var best: Int64 = CLAMP
    for (i in 0..n) {
        baseSum += baseArr[i]
        U += upArr[i]
        F += zArr[i]
        if (epsArr[i] != 0) {
            let idx = bsearch(vals, epsArr[i]) + 1
            fw.add(idx, epsArr[i])
            p += 1
            sumEps += epsArr[i]
        }
        if (U >= T) {
            var cost: Int64 = 0
            if (F < T) {
                let R = T - F
                if (R <= p) {
                    let pos = fw.kth(R)
                    let before = fw.countPref(pos - 1)
                    cost = fw.sumPref(pos - 1) + (R - before) * vals[pos - 1]
                } else {
                    cost = sumEps
                    if (R - p > CLAMP / D) {
                        cost = CLAMP
                    } else {
                        cost += (R - p) * D
                    }
                }
            }
            if (baseSum + cost < best) {
                best = baseSum + cost
            }
            if (F >= T) {
                break
            }
        }
    }
    if (best <= hp - 1) {
        println(hp - best)
    } else {
        println(-1)
    }
}

main() {
    solve()
}
