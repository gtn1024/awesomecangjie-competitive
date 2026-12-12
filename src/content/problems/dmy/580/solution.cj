import std.env.*
import std.collection.*
import std.sort.*

const MOD: Int64 = 998244353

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

var bit = Array<Int64>(0, { _ => 0 })
var bitN: Int64 = 0

func bitAdd(idx: Int64, delta: Int64) {
    var i = idx
    while (i <= bitN) {
        bit[i] = (bit[i] + delta) % MOD
        i += i & (-i)
    }
}

func bitSum(idx: Int64): Int64 {
    var i = idx
    var s: Int64 = 0
    while (i > 0) {
        s = (s + bit[i]) % MOD
        i -= i & (-i)
    }
    return s
}

func comp(x: Int64, uniq: ArrayList<Int64>): Int64 {
    var lo: Int64 = 0
    var hi: Int64 = uniq.size - 1
    while (lo < hi) {
        let mid = (lo + hi) / 2
        if (uniq[mid] < x) {
            lo = mid + 1
        } else {
            hi = mid
        }
    }
    return lo + 1
}

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    let n = nextInt()
    let a = Array<Int64>(n, { _ => nextInt() })

    let vals = a.clone()
    sort(vals)
    let uniq = ArrayList<Int64>()
    for (i in 0..n) {
        if (i == 0 || vals[i] != vals[i - 1]) {
            uniq.add(vals[i])
        }
    }
    let m = uniq.size

    let cp = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) {
        cp[i] = comp(a[i], uniq)
    }

    let pow2 = Array<Int64>(n + 1, { _ => 0 })
    pow2[0] = 1
    var i: Int64 = 1
    while (i <= n) {
        pow2[i] = pow2[i - 1] * 2 % MOD
        i += 1
    }

    // L[i] = sum_{p<=i, a_p < a_i} 2^{p-1}  (1-based p)
    bitN = m
    bit = Array<Int64>(m + 2, { _ => 0 })
    let L = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) {
        L[i] = bitSum(cp[i] - 1)
        bitAdd(cp[i], pow2[i])
    }

    // R[j] = sum_{q>=j, a_q < a_j} 2^{n-q}  (1-based q)
    bit = Array<Int64>(m + 2, { _ => 0 })
    let R = Array<Int64>(n, { _ => 0 })
    var j: Int64 = n - 1
    while (j >= 0) {
        R[j] = bitSum(cp[j] - 1)
        bitAdd(cp[j], pow2[n - 1 - j])
        j -= 1
    }

    // order indices by (compressed value, position)
    let enc = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) {
        enc[i] = cp[i] * n + i
    }
    sort(enc)

    var total: Int64 = 0
    var acc: Int64 = 0
    var prevCp: Int64 = -1
    for (i in 0..n) {
        let idx = enc[i] % n
        let c = cp[idx]
        if (c != prevCp) {
            acc = 0
            prevCp = c
        }
        total = (total + R[idx] * ((L[idx] + acc) % MOD)) % MOD
        acc = (acc * 2 + L[idx]) % MOD
    }
    println(total)
}
