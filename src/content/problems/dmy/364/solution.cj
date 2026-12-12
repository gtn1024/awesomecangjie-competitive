import std.env.*
import std.convert.*
import std.collection.*
import std.sort.*

// 递增段数
func segs(a: Array<Int64>): Int64 {
    var c: Int64 = 0
    var first = true
    var prev: Int64 = 0
    for (v in a) {
        if (first || prev > v) {
            c += 1
        }
        prev = v
        first = false
    }
    return c
}

// 切片 [lo, hi)
func slice(a: Array<Int64>, lo: Int64, hi: Int64): Array<Int64> {
    let nn = hi - lo
    let r = Array<Int64>(nn, { _ => 0 })
    var i: Int64 = 0
    while (i < nn) {
        r[i] = a[lo + i]
        i += 1
    }
    return r
}

// 值归并（稳定，保持 x、y 内部顺序）
func valueMerge(x: Array<Int64>, y: Array<Int64>): Array<Int64> {
    let nx = x.size
    let ny = y.size
    let out = Array<Int64>(nx + ny, { _ => 0 })
    var i: Int64 = 0
    var j: Int64 = 0
    var t: Int64 = 0
    while (i < nx && j < ny) {
        if (x[i] <= y[j]) {
            out[t] = x[i]
            i += 1
        } else {
            out[t] = y[j]
            j += 1
        }
        t += 1
    }
    while (i < nx) {
        out[t] = x[i]
        i += 1
        t += 1
    }
    while (j < ny) {
        out[t] = y[j]
        j += 1
        t += 1
    }
    return out
}

// 值归并后的段数（不物化输出）
func mergeSegs(x: Array<Int64>, y: Array<Int64>): Int64 {
    var i: Int64 = 0
    var j: Int64 = 0
    let nx = x.size
    let ny = y.size
    var desc: Int64 = 0
    var has = false
    var last: Int64 = 0
    while (i < nx && j < ny) {
        var v: Int64 = 0
        if (x[i] <= y[j]) {
            v = x[i]
            i += 1
        } else {
            v = y[j]
            j += 1
        }
        if (has && last > v) {
            desc += 1
        }
        last = v
        has = true
    }
    while (i < nx) {
        let v = x[i]
        i += 1
        if (has && last > v) {
            desc += 1
        }
        last = v
        has = true
    }
    while (j < ny) {
        let v = y[j]
        j += 1
        if (has && last > v) {
            desc += 1
        }
        last = v
        has = true
    }
    return desc + 1
}

// 段边界（下降点下标）
func boundaries(a: Array<Int64>): ArrayList<Int64> {
    let res = ArrayList<Int64>()
    var i: Int64 = 1
    while (i < a.size) {
        if (a[i - 1] > a[i]) {
            res.add(i)
        }
        i += 1
    }
    return res
}

func isSorted(a: Array<Int64>): Bool {
    var i: Int64 = 1
    while (i < a.size) {
        if (a[i - 1] > a[i]) {
            return false
        }
        i += 1
    }
    return true
}

// 候选切分点去重排序
func uniqueSorted(xs: ArrayList<Int64>): ArrayList<Int64> {
    let arr = Array<Int64>(xs.size, { _ => 0 })
    var i: Int64 = 0
    for (v in xs) {
        arr[i] = v
        i += 1
    }
    sort(arr)
    let res = ArrayList<Int64>()
    var prev: Int64 = -1
    var first = true
    for (v in arr) {
        if (first || v != prev) {
            res.add(v)
        }
        prev = v
        first = false
    }
    return res
}

main() {
    let reader = getStdIn()
    let nm = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = nm[0]
    let m = n / 2
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    let ans = ArrayList<String>()
    var cur = a
    var guard: Int64 = 0
    while (!isSorted(cur)) {
        guard += 1
        if (guard > 2 * n + 5) {
            break
        }
        let L = slice(cur, 0, m)
        let R = slice(cur, m, n)
        let p = segs(L)
        let q = segs(R)
        if (p == 1 && q == 1) {
            // 两半各自递增：一步按值归并排序
            let S = Array<Int64>(n, { _ => 0 })
            for (v in L) {
                S[v - 1] = 1
            }
            let sb = StringBuilder()
            for (i in 0..n) {
                if (S[i] == 1) {
                    sb.append(r'l')
                } else {
                    sb.append(r'r')
                }
            }
            ans.add(sb.toString())
            break
        }
        // 候选切分点
        let cands = ArrayList<Int64>()
        let mm2 = m / 2
        for (k in [mm2, mm2 - 1, mm2 + 1, 1, m - 1]) {
            if (k > 0 && k < m) {
                cands.add(k)
            }
        }
        let lb = boundaries(L)
        let rb = boundaries(R)
        if (p <= 10) {
            for (k in lb) {
                cands.add(k)
            }
        } else if (lb.size > 0) {
            // 离 m/2 最近的一个
            var best: Int64 = lb[0]
            var bd: Int64 = 1000000000
            for (k in lb) {
                let d = if (k > mm2) { k - mm2 } else { mm2 - k }
                if (d < bd) {
                    bd = d
                    best = k
                }
            }
            cands.add(best)
        }
        if (q <= 10) {
            for (j in rb) {
                cands.add(m - j)
            }
        } else if (rb.size > 0) {
            var best: Int64 = m - rb[0]
            var bd: Int64 = 1000000000
            for (j in rb) {
                let k = m - j
                let d = if (k > mm2) { k - mm2 } else { mm2 - k }
                if (d < bd) {
                    bd = d
                    best = k
                }
            }
            cands.add(best)
        }
        let ks = uniqueSorted(cands)
        var bestK: Int64 = ks[0]
        var bestSum: Int64 = 1000000000
        var bestMax: Int64 = 1000000000
        for (k in ks) {
            let d1 = mergeSegs(slice(L, 0, k), slice(R, 0, m - k))
            let d2 = mergeSegs(slice(L, k, m), slice(R, m - k, m))
            let s1 = d1 + d2
            let mx = if (d1 > d2) { d1 } else { d2 }
            if (s1 < bestSum || (s1 == bestSum && mx < bestMax)) {
                bestSum = s1
                bestMax = mx
                bestK = k
            }
        }
        if (bestSum >= p + q) {
            // 兜底：全扫（理论保证存在下降切分）
            var found = false
            var k2: Int64 = 1
            while (k2 < m && !found) {
                let e1 = mergeSegs(slice(L, 0, k2), slice(R, 0, m - k2))
                let e2 = mergeSegs(slice(L, k2, m), slice(R, m - k2, m))
                if (e1 + e2 < p + q) {
                    bestK = k2
                    found = true
                }
                k2 += 1
            }
        }
        // 构造 z = 值归并(左前缀, 右前缀) + 值归并(左后缀, 右后缀)
        let left = valueMerge(slice(L, 0, bestK), slice(R, 0, m - bestK))
        let right = valueMerge(slice(L, bestK, m), slice(R, m - bestK, m))
        let z = Array<Int64>(n, { _ => 0 })
        var t: Int64 = 0
        for (v in left) {
            z[t] = v
            t += 1
        }
        for (v in right) {
            z[t] = v
            t += 1
        }
        // S：z 中来自 L 的位置标 l
        let lset = Array<Bool>(n + 1, { _ => false })
        for (v in L) {
            lset[v] = true
        }
        let sb = StringBuilder()
        for (v in z) {
            if (lset[v]) {
                sb.append(r'l')
            } else {
                sb.append(r'r')
            }
        }
        ans.add(sb.toString())
        cur = z
    }

    println(ans.size)
    for (s in ans) {
        println(s)
    }
}
