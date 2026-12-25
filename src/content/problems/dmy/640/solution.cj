import std.env.*

var gdata = Array<Byte>(0, { _ => 0 })
var gpos: Int64 = 0

func nextInt(): Int64 {
    while (gpos < gdata.size && Int64(gdata[gpos]) <= 32) { gpos += 1 }
    var x: Int64 = 0
    var neg = false
    if (gpos < gdata.size && gdata[gpos] == UInt8(45)) { neg = true; gpos += 1 }
    while (gpos < gdata.size && Int64(gdata[gpos]) > 32) {
        x = x * 10 + Int64(gdata[gpos]) - 48
        gpos += 1
    }
    if (neg) { return -x }
    return x
}

func insertionSort(a: Array<Int64>, l: Int64, r: Int64) {
    var i = l + 1
    while (i < r) {
        let v = a[i]
        var j = i - 1
        while (j >= l && a[j] > v) {
            a[j + 1] = a[j]
            j -= 1
        }
        a[j + 1] = v
        i += 1
    }
}

func qsort(a: Array<Int64>, left: Int64, right: Int64): Unit {
    var l = left
    var r = right
    while (r - l > 16) {
        let mid = (l + r) / 2
        if (a[mid] < a[l]) { let t = a[mid]; a[mid] = a[l]; a[l] = t }
        if (a[r - 1] < a[l]) { let t = a[r - 1]; a[r - 1] = a[l]; a[l] = t }
        if (a[mid] < a[r - 1]) { let t = a[mid]; a[mid] = a[r - 1]; a[r - 1] = t }
        let pivot = a[r - 1]
        var i = l
        var j = r - 1
        while (true) {
            i += 1
            while (a[i] < pivot) { i += 1 }
            j -= 1
            while (a[j] > pivot) { j -= 1 }
            if (i >= j) { break }
            let t = a[i]; a[i] = a[j]; a[j] = t
        }
        let t = a[i]; a[i] = a[r - 1]; a[r - 1] = t
        if (i - l < r - i) {
            qsort(a, l, i)
            l = i + 1
        } else {
            qsort(a, i + 1, r)
            r = i
        }
    }
    insertionSort(a, l, r)
}

func solve() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    let n = nextInt()
    let m = nextInt()
    let k = nextInt()
    let q = nextInt()
    let head = Array<Int64>(n + 1, { _ => -1 })
    let to = Array<Int64>(2 * m, { _ => 0 })
    let nxt = Array<Int64>(2 * m, { _ => 0 })
    var ec: Int64 = 0
    for (_ in 0..m) {
        let u = nextInt()
        let v = nextInt()
        to[ec] = v; nxt[ec] = head[u]; head[u] = ec; ec += 1
        to[ec] = u; nxt[ec] = head[v]; head[v] = ec; ec += 1
    }
    let sources = Array<Int64>(k, { _ => 0 })
    for (i in 0..k) { sources[i] = nextInt() }

    let src1 = Array<Int64>(n + 1, { _ => -1 })
    let d1 = Array<Int64>(n + 1, { _ => 0 })
    let src2 = Array<Int64>(n + 1, { _ => -1 })
    let d2 = Array<Int64>(n + 1, { _ => 0 })
    let cap = 2 * n + 5
    let qv = Array<Int64>(cap, { _ => 0 })
    let qs = Array<Int64>(cap, { _ => 0 })
    let qd = Array<Int64>(cap, { _ => 0 })
    var qh: Int64 = 0
    var qt: Int64 = 0
    for (s in sources) {
        src1[s] = s
        qv[qt] = s; qs[qt] = s; qd[qt] = 0
        qt += 1
    }
    while (qh < qt) {
        let u = qv[qh]
        let s = qs[qh]
        let nd = qd[qh] + 1
        qh += 1
        var e = head[u]
        while (e != -1) {
            let v = to[e]
            e = nxt[e]
            if (src1[v] == -1) {
                src1[v] = s
                d1[v] = nd
            } else if (src2[v] == -1 && src1[v] != s) {
                src2[v] = s
                d2[v] = nd
            } else {
                continue
            }
            qv[qt] = v; qs[qt] = s; qd[qt] = nd
            qt += 1
        }
    }

    let gs = Array<Int64>(n + 2, { _ => 0 })
    let ge = Array<Int64>(n + 2, { _ => 0 })
    for (v in 1..=n) {
        let s = src1[v]
        ge[s] += 1
    }
    var pos: Int64 = 0
    for (s in 1..=n) {
        gs[s] = pos
        pos += ge[s]
        ge[s] = pos
    }
    let cur = Array<Int64>(n + 2, { _ => 0 })
    for (s in 1..=n) { cur[s] = gs[s] }
    let deltas = Array<Int64>(n, { _ => 0 })
    var base: Int64 = 0
    for (v in 1..=n) {
        base += d1[v]
        let s = src1[v]
        deltas[cur[s]] = d2[v] - d1[v]
        cur[s] += 1
    }
    for (s in 1..=n) {
        if (ge[s] - gs[s] > 1) {
            qsort(deltas, gs[s], ge[s])
        }
    }
    let pref = Array<Int64>(n + 1, { _ => 0 })
    for (i in 0..n) {
        pref[i + 1] = pref[i] + deltas[i]
    }
    for (_ in 0..q) {
        let x = nextInt()
        let w = nextInt()
        let l = gs[x]
        let r = ge[x]
        var lo = l
        var hi = r
        while (lo < hi) {
            let mid = (lo + hi) / 2
            if (deltas[mid] <= w) {
                lo = mid + 1
            } else {
                hi = mid
            }
        }
        let ans = base + (pref[lo] - pref[l]) + (r - lo) * w
        println(ans)
    }
}

main() {
    solve()
}
