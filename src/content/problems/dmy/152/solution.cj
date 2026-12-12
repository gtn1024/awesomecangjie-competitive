import std.env.*
import std.convert.*

var buf: Array<Byte> = Array<Byte>(1, { _ => 0 })
var pos: Int64 = 0

func nextInt(): Int64 {
    let sz = buf.size
    var p = pos
    while (p < sz && Int64(buf[p]) <= 32) { p = p + 1 }
    var v: Int64 = 0
    while (p < sz) {
        let c = Int64(buf[p])
        if (c < 48 || c > 57) { break }
        v = v * 10 + (c - 48)
        p = p + 1
    }
    pos = p
    return v
}

func siftDown(a: Array<Int64>, start: Int64, end: Int64): Unit {
    var root = start
    while (true) {
        let child = root * 2 + 1
        if (child > end) { break }
        var swap = root
        if (a[swap] < a[child]) { swap = child }
        if (child + 1 <= end && a[swap] < a[child + 1]) { swap = child + 1 }
        if (swap == root) { break }
        let tmp = a[root]
        a[root] = a[swap]
        a[swap] = tmp
        root = swap
    }
}

func heapSort(a: Array<Int64>): Unit {
    let n = a.size
    var i = n / 2 - 1
    while (i >= 0) {
        siftDown(a, i, n - 1)
        i = i - 1
    }
    var end = n - 1
    while (end > 0) {
        let tmp = a[0]
        a[0] = a[end]
        a[end] = tmp
        end = end - 1
        siftDown(a, 0, end)
    }
}

func find(par: Array<Int64>, x: Int64): Int64 {
    var r = x
    while (par[r] != r) { r = par[r] }
    var c = x
    while (par[c] != c) {
        let nxt = par[c]
        par[c] = r
        c = nxt
    }
    return r
}

main() {
    let reader = getStdIn()
    let chunk = Array<Byte>(1 << 20, { _ => 0 })
    var arr = Array<Byte>(1 << 20, { _ => 0 })
    var len: Int64 = 0
    while (true) {
        let got = reader.read(chunk)
        if (got == 0) { break }
        if (len + got > arr.size) {
            var cap = arr.size
            while (cap < len + got) { cap = cap * 2 }
            let nb = Array<Byte>(cap, { _ => 0 })
            for (i in 0..len) { nb[i] = arr[i] }
            arr = nb
        }
        for (i in 0..got) { arr[len + i] = chunk[i] }
        len = len + got
    }
    buf = arr
    let n = nextInt()
    let m = nextInt()
    let u = Array<Int64>(m, { _ => 0 })
    let v = Array<Int64>(m, { _ => 0 })
    let key = Array<Int64>(m, { _ => 0 })
    for (i in 0..m) {
        let a = nextInt()
        let b = nextInt()
        let w = nextInt()
        u[i] = a
        v[i] = b
        key[i] = (w << 20) | i
    }
    heapSort(key)
    let par = Array<Int64>(n + 1, { _ => 0 })
    let sz = Array<Int64>(n + 1, { _ => 1 })
    for (i in 1..=n) { par[i] = i }
    let chosen = Array<Int64>(n, { _ => 0 })
    var cnt: Int64 = 0
    for (i in 0..m) {
        let w = key[i] >> 20
        let idx = key[i] & 1048575
        let a = u[idx]
        let b = v[idx]
        let ra = find(par, a)
        let rb = find(par, b)
        if (ra != rb) {
            if (sz[ra] < sz[rb]) {
                par[ra] = rb
                sz[rb] = sz[rb] + sz[ra]
            } else {
                par[rb] = ra
                sz[ra] = sz[ra] + sz[rb]
            }
            chosen[cnt] = w
            cnt = cnt + 1
            if (cnt == n - 1) { break }
        }
    }
    let pref = Array<Int64>(cnt + 1, { _ => 0 })
    for (i in 1..=cnt) { pref[i] = pref[i - 1] + chosen[i - 1] }
    let q = nextInt()
    for (_ in 0..q) {
        let x = nextInt()
        var lo: Int64 = 0
        var hi: Int64 = cnt
        while (lo < hi) {
            let mid = (lo + hi) / 2
            if (chosen[mid] < x) { lo = mid + 1 } else { hi = mid }
        }
        println(pref[lo] + (n - 1 - lo) * x)
    }
}
