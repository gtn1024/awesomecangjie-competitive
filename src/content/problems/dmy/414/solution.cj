import std.convert.*
import std.env.*

let MOD: Int64 = 998244353
let K: Int64 = 8

// 线段树：seg[node * 9 + j] = 该结点区间内 sum(C(a_i, j))，j = 0..8
var seg = Array<Int64>(1, { _ => 0 })
var lazy = Array<Int64>(1, { _ => 0 })
// apply 时复用的临时数组（递归不重入，可安全复用）
var cbuf = Array<Int64>(9, { _ => 0 })
var obuf = Array<Int64>(9, { _ => 0 })
// inv[i] = i 在模 MOD 下的逆元，i = 1..8
var inv = Array<Int64>(9, { _ => 0 })

func pull(node: Int64): Unit {
    let base = node * 9
    let bl = (node * 2) * 9
    let br = (node * 2 + 1) * 9
    var j: Int64 = 0
    while (j <= K) {
        seg[base + j] = (seg[bl + j] + seg[br + j]) % MOD
        j = j + 1
    }
}

// 对结点整体加 y：利用范德蒙德卷积 C(x+y, j) = sum_{t<=j} C(x, t) * C(y, j-t)
func apply(node: Int64, y: Int64): Unit {
    let base = node * 9
    cbuf[0] = 1
    var d: Int64 = 1
    while (d <= K) {
        cbuf[d] = cbuf[d - 1] * ((y - d + 1 + MOD) % MOD) % MOD * inv[d] % MOD
        d = d + 1
    }
    var t: Int64 = 0
    while (t <= K) {
        obuf[t] = seg[base + t]
        t = t + 1
    }
    var j: Int64 = 0
    while (j <= K) {
        var s: Int64 = 0
        var tt: Int64 = 0
        while (tt <= j) {
            s = (s + obuf[tt] * cbuf[j - tt]) % MOD
            tt = tt + 1
        }
        seg[base + j] = s
        j = j + 1
    }
    lazy[node] = (lazy[node] + y) % MOD
}

func pushdown(node: Int64): Unit {
    if (lazy[node] != 0) {
        apply(node * 2, lazy[node])
        apply(node * 2 + 1, lazy[node])
        lazy[node] = 0
    }
}

func build(node: Int64, l: Int64, r: Int64, a: Array<Int64>): Unit {
    if (l == r) {
        let base = node * 9
        let x = a[l - 1] % MOD
        seg[base] = 1
        var j: Int64 = 1
        while (j <= K) {
            seg[base + j] = seg[base + j - 1] * ((x - j + 1 + MOD) % MOD) % MOD * inv[j] % MOD
            j = j + 1
        }
        return
    }
    let mid = (l + r) / 2
    build(node * 2, l, mid, a)
    build(node * 2 + 1, mid + 1, r, a)
    pull(node)
}

func add(node: Int64, l: Int64, r: Int64, ql: Int64, qr: Int64, y: Int64): Unit {
    if (ql <= l && r <= qr) {
        apply(node, y)
        return
    }
    pushdown(node)
    let mid = (l + r) / 2
    if (ql <= mid) {
        add(node * 2, l, mid, ql, qr, y)
    }
    if (qr > mid) {
        add(node * 2 + 1, mid + 1, r, ql, qr, y)
    }
    pull(node)
}

func query(node: Int64, l: Int64, r: Int64, ql: Int64, qr: Int64, k: Int64): Int64 {
    if (ql <= l && r <= qr) {
        return seg[node * 9 + k]
    }
    pushdown(node)
    let mid = (l + r) / 2
    var ans: Int64 = 0
    if (ql <= mid) {
        ans = (ans + query(node * 2, l, mid, ql, qr, k)) % MOD
    }
    if (qr > mid) {
        ans = (ans + query(node * 2 + 1, mid + 1, r, ql, qr, k)) % MOD
    }
    return ans
}

main() {
    let reader = getStdIn()
    let nm = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = nm[0]
    let q = nm[1]
    seg = Array<Int64>(4 * n * 9, { _ => 0 })
    lazy = Array<Int64>(4 * n, { _ => 0 })
    inv[1] = 1
    var i: Int64 = 2
    while (i <= K) {
        inv[i] = (MOD - (MOD / i) * inv[MOD % i] % MOD) % MOD
        i = i + 1
    }
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    build(1, 1, n, a)
    var qi: Int64 = 0
    while (qi < q) {
        let op = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        if (op[0] == 1) {
            add(1, 1, n, op[1], op[2], op[3] % MOD)
        } else {
            let ans = query(1, 1, n, op[1], op[2], op[3])
            println(ans)
        }
        qi = qi + 1
    }
}
