import std.env.*
import std.convert.*
import std.collection.*

var gdata = Array<Byte>(0, { _ => 0 })
var gpos: Int64 = 0

func nextInt(): Int64 {
    while (gpos < gdata.size && Int64(gdata[gpos]) <= 32) { gpos += 1 }
    var x: Int64 = 0
    while (gpos < gdata.size && Int64(gdata[gpos]) > 32) {
        x = x * 10 + Int64(gdata[gpos]) - 48
        gpos += 1
    }
    return x
}

let INF: Int64 = 1 << 60

class Seg {
    var n: Int64 = 0
    var mn1 = Array<Int64>(0, { _ => 0 })
    var mn2 = Array<Int64>(0, { _ => 0 })
    var c1 = Array<Int64>(0, { _ => 0 })
    var c2 = Array<Int64>(0, { _ => 0 })
    var lz = Array<Int64>(0, { _ => 0 })

    init(size: Int64) {
        n = size
        mn1 = Array<Int64>(4 * size + 4, { _ => 0 })
        mn2 = Array<Int64>(4 * size + 4, { _ => 0 })
        c1 = Array<Int64>(4 * size + 4, { _ => 0 })
        c2 = Array<Int64>(4 * size + 4, { _ => 0 })
        lz = Array<Int64>(4 * size + 4, { _ => 0 })
        build(1, 1, n)
    }

    func pull(idx: Int64) {
        let l = idx * 2
        let r = idx * 2 + 1
        let m1 = min(mn1[l], mn1[r])
        var cc1: Int64 = 0
        if (mn1[l] == m1) { cc1 += c1[l] }
        if (mn1[r] == m1) { cc1 += c1[r] }
        var m2 = INF
        if (mn1[l] > m1 && mn1[l] < m2) { m2 = mn1[l] }
        if (mn1[r] > m1 && mn1[r] < m2) { m2 = mn1[r] }
        if (mn2[l] < m2) { m2 = mn2[l] }
        if (mn2[r] < m2) { m2 = mn2[r] }
        var cc2: Int64 = 0
        if (m2 < INF) {
            if (mn1[l] == m2) { cc2 += c1[l] }
            if (mn2[l] == m2) { cc2 += c2[l] }
            if (mn1[r] == m2) { cc2 += c1[r] }
            if (mn2[r] == m2) { cc2 += c2[r] }
        }
        mn1[idx] = m1
        c1[idx] = cc1
        mn2[idx] = m2
        c2[idx] = cc2
    }

    func apply(idx: Int64, v: Int64) {
        mn1[idx] += v
        mn2[idx] += v
        lz[idx] += v
    }

    func push(idx: Int64) {
        if (lz[idx] != 0) {
            apply(idx * 2, lz[idx])
            apply(idx * 2 + 1, lz[idx])
            lz[idx] = 0
        }
    }

    func build(idx: Int64, l: Int64, r: Int64): Unit {
        if (l == r) {
            mn1[idx] = INF
            c1[idx] = 1
            mn2[idx] = INF
            c2[idx] = 0
            return
        }
        let mid = (l + r) / 2
        build(idx * 2, l, mid)
        build(idx * 2 + 1, mid + 1, r)
        pull(idx)
    }

    func set(idx: Int64, l: Int64, r: Int64, pos: Int64, v: Int64): Unit {
        if (l == r) {
            mn1[idx] = v
            c1[idx] = 1
            mn2[idx] = INF
            c2[idx] = 0
            return
        }
        push(idx)
        let mid = (l + r) / 2
        if (pos <= mid) {
            set(idx * 2, l, mid, pos, v)
        } else {
            set(idx * 2 + 1, mid + 1, r, pos, v)
        }
        pull(idx)
    }

    func add(idx: Int64, l: Int64, r: Int64, ql: Int64, qr: Int64, v: Int64): Unit {
        if (ql > qr) { return }
        if (ql <= l && r <= qr) {
            apply(idx, v)
            return
        }
        push(idx)
        let mid = (l + r) / 2
        if (ql <= mid) { add(idx * 2, l, mid, ql, qr, v) }
        if (qr > mid) { add(idx * 2 + 1, mid + 1, r, ql, qr, v) }
        pull(idx)
    }

    func countLe1(): Int64 {
        if (mn1[1] > 1) { return 0 }
        if (mn1[1] == 1) { return c1[1] }
        var res = c1[1]
        if (mn2[1] == 1) { res += c2[1] }
        return res
    }
}

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    let n = nextInt()
    let a = Array<Int64>(n + 1, { _ => 0 })
    for (i in 1..=n) { a[i] = nextInt() }
    let f = Array<Int64>(n + 1, { _ => 0 })
    let g = Array<Int64>(n + 1, { _ => 0 })
    let prv = Array<Int64>(n + 1, { _ => 0 })
    let firstPos = Array<Int64>(n + 1, { _ => 0 })
    let lastPos = Array<Int64>(n + 1, { _ => 0 })
    for (i in 1..=n) {
        let v = a[i]
        if (firstPos[v] == 0) { firstPos[v] = i }
        prv[i] = lastPos[v]
        lastPos[v] = i
    }
    for (i in 1..=n) {
        f[i] = firstPos[a[i]]
        g[i] = lastPos[a[i]]
    }
    // 完整块分解：值不会跨块
    let bs = ArrayList<Int64>()
    let be = ArrayList<Int64>()
    var s: Int64 = 1
    while (s <= n) {
        var e = s
        var cur = g[s]
        while (e < cur) {
            e += 1
            if (g[e] > cur) { cur = g[e] }
        }
        bs.add(s)
        be.add(e)
        s = e + 1
    }
    let k = bs.size
    // (a) 块的连续并（c=0 区间），去掉整个数组
    var ans: Int64 = k * (k + 1) / 2 - 1
    let arrA = Array<Int64>(k, { _ => 0 })
    let arrB = Array<Int64>(k, { _ => 0 })
    let arrC = Array<Int64>(k, { _ => 0 })
    let arrD = Array<Int64>(k, { _ => 0 })
    for (bi in 0..k) {
        let st = bs[bi]
        let en = be[bi]
        let m = en - st + 1
        // (b) 块内 c<=1 的区间数（扫描线 + 线段树），最后去掉整块本身
        let seg = Seg(m)
        var good: Int64 = 0
        for (r in 1..=m) {
            let p = st + r - 1
            seg.set(1, 1, m, r, 0)
            var d: Int64 = 0
            if (f[p] == p && g[p] > p) { d += 1 }
            if (g[p] == p && f[p] < p) { d -= 1 }
            if (d != 0) { seg.add(1, 1, m, 1, r, d) }
            if (prv[p] >= 1) { seg.add(1, 1, m, prv[p] - st + 2, r, 1) }
            if (g[p] == p) { seg.add(1, 1, m, f[p] - st + 2, r, 1) }
            good += seg.countLe1()
        }
        ans += good - 1
        // 每个位置向左/向右看时的跨界值个数（按值差分）
        let diffL = Array<Int64>(m + 2, { _ => 0 })
        let diffR = Array<Int64>(m + 2, { _ => 0 })
        for (p in st..=en) {
            if (f[p] == p) {
                let fl = f[p] - st + 1
                let gl = g[p] - st + 1
                if (fl + 1 <= gl) {
                    diffL[fl + 1] += 1
                    diffL[gl + 1] -= 1
                }
                if (fl <= gl - 1) {
                    diffR[fl] += 1
                    diffR[gl] -= 1
                }
            }
        }
        var curL: Int64 = 0
        var curR: Int64 = 0
        for (i in 1..=m) {
            curL += diffL[i]
            curR += diffR[i]
            if (curL == 0) { arrA[bi] += 1 }
            if (curL == 1) { arrB[bi] += 1 }
            if (curR == 0) { arrC[bi] += 1 }
            if (curR == 1) { arrD[bi] += 1 }
        }
    }
    // (c) 跨块区间：左端块贡献 LC，右端块贡献 RC，要求 LC+RC<=1
    var span: Int64 = 0
    var preA: Int64 = 0
    var preB: Int64 = 0
    for (bi in 0..k) {
        span += (arrC[bi] + arrD[bi]) * preA + arrC[bi] * preB
        preA += arrA[bi]
        preB += arrB[bi]
    }
    ans += span - k * (k - 1) / 2
    println(ans)
}
