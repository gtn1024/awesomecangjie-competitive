import std.env.*
import std.convert.*
import std.sort.*

let reader = getStdIn()

func insertSorted(buf: Array<Int64>, sz: Int64, v: Int64): Int64 {
    var p = sz - 1
    while (p >= 0 && buf[p] > v) {
        buf[p + 1] = buf[p]
        p -= 1
    }
    buf[p + 1] = v
    return sz + 1
}

func removeSorted(buf: Array<Int64>, sz: Int64, v: Int64): Int64 {
    var p = 0
    while (buf[p] != v) {
        p += 1
    }
    while (p + 1 < sz) {
        buf[p] = buf[p + 1]
        p += 1
    }
    return sz - 1
}

func hasTriangle(buf: Array<Int64>, sz: Int64): Bool {
    if (sz >= 45) {
        return true
    }
    var t = 2
    while (t < sz) {
        if (buf[t - 2] + buf[t - 1] > buf[t]) {
            return true
        }
        t += 1
    }
    return false
}

func solve(): Unit {
    let n = Int64.parse(reader.readln().getOrThrow())
    let ls = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let sa = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let idx = Array<Int64>(n, { i => i })
    sort(idx, lessThan: { x: Int64, y: Int64 => sa[x] < sa[y] })
    let l = Array<Int64>(n, { i => ls[idx[i]] })
    let a = Array<Int64>(n, { i => sa[idx[i]] })
    let buf = Array<Int64>(64, { _ => 0 })
    var sz = 0
    var i = 0
    var j = -1
    var ans = Int64.Max
    while (i < n) {
        if (j < i) {
            j += 1
            sz = insertSorted(buf, sz, l[j])
        }
        while (j + 1 < n && !hasTriangle(buf, sz)) {
            j += 1
            sz = insertSorted(buf, sz, l[j])
        }
        if (hasTriangle(buf, sz)) {
            let d = a[j] - a[i]
            if (d < ans) {
                ans = d
            }
        }
        sz = removeSorted(buf, sz, l[i])
        i += 1
    }
    if (ans == Int64.Max) {
        println("-1")
    } else {
        println(ans)
    }
}

main() {
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        solve()
    }
}
