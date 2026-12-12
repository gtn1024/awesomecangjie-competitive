import std.env.*
import std.convert.*

func modPow(base: Int64, exp: Int64, mod: Int64): Int64 {
    var b = base % mod
    var e = exp
    var r: Int64 = 1
    while (e > 0) {
        if (e % 2 == 1) {
            r = (r * b) % mod
        }
        b = (b * b) % mod
        e = e / 2
    }
    return r
}

func mergeSort(lo: Int64, hi: Int64, perm: Array<Int64>, tmp: Array<Int64>, key: Array<Int64>): Unit {
    if (hi - lo <= 1) {
        return
    }
    let mid = lo + (hi - lo) / 2
    mergeSort(lo, mid, perm, tmp, key)
    mergeSort(mid, hi, perm, tmp, key)
    var i = lo
    var j = mid
    var t = lo
    while (i < mid && j < hi) {
        if (key[perm[i]] < key[perm[j]]) {
            tmp[t] = perm[i]
            i += 1
        } else {
            tmp[t] = perm[j]
            j += 1
        }
        t += 1
    }
    while (i < mid) {
        tmp[t] = perm[i]
        i += 1
        t += 1
    }
    while (j < hi) {
        tmp[t] = perm[j]
        j += 1
        t += 1
    }
    var u = lo
    while (u < hi) {
        perm[u] = tmp[u]
        u += 1
    }
}

func bitAdd(bit: Array<Int64>, n: Int64, idx: Int64, w: Int64): Unit {
    var x = idx
    while (x <= n) {
        bit[x] = bit[x] + w
        x += x & (-x)
    }
}

func bitSum(bit: Array<Int64>, idx: Int64): Int64 {
    var x = idx
    var s: Int64 = 0
    while (x > 0) {
        s = s + bit[x]
        x -= x & (-x)
    }
    return s
}

main() {
    let MOD: Int64 = 998244353
    let inv100 = modPow(100, MOD - 2, MOD)
    let reader = getStdIn()

    let n = Int64.parse(reader.readln().getOrThrow())
    let cap = n * 10

    let valArr = Array<Int64>(cap, { _ => 0 })
    let cArr = Array<Int64>(cap, { _ => 0 })
    let posArr = Array<Int64>(cap, { _ => 0 })
    let mArr = Array<Int64>(n, { _ => 0 })
    let startOf = Array<Int64>(n, { _ => 0 })
    let gArr = Array<Int64>(n, { _ => 0 })

    var total: Int64 = 0
    for (i in 0..n) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let m = line[0]
        mArr[i] = m
        startOf[i] = total
        var ord = Array<Int64>(m, { _ => 0 })
        for (j in 0..m) {
            ord[j] = j
        }
        for (j in 1..m) {
            let vj = line[2 * j + 1]
            var t2 = j
            while (t2 > 0 && line[2 * ord[t2 - 1] + 1] > vj) {
                ord[t2] = ord[t2 - 1]
                t2 -= 1
            }
            ord[t2] = j
        }
        var pref: Int64 = 0
        var gg: Int64 = 0
        for (j in 0..m) {
            let cc = line[2 * ord[j] + 2]
            gg = (gg + cc * pref) % MOD
            pref = pref + cc
        }
        gArr[i] = ((gg % MOD) * inv100 % MOD) * inv100 % MOD
        for (j in 0..m) {
            let id = total + j
            valArr[id] = line[2 * j + 1]
            cArr[id] = line[2 * j + 2]
            posArr[id] = i
        }
        total += m
    }

    let perm = Array<Int64>(cap, { _ => 0 })
    let tmp = Array<Int64>(cap, { _ => 0 })
    for (i in 0..total) {
        perm[i] = i
    }
    mergeSort(0, total, perm, tmp, valArr)
    let rankArr = Array<Int64>(cap, { _ => 0 })
    for (i in 0..total) {
        rankArr[perm[i]] = i
    }

    let Q = Int64.parse(reader.readln().getOrThrow())
    let sc = Q * 10
    let head = Array<Int64>(cap, { _ => -1 })
    let nxt = Array<Int64>(sc, { _ => -1 })
    let lArr = Array<Int64>(sc, { _ => 0 })
    let rArr = Array<Int64>(sc, { _ => 0 })
    let qidArr = Array<Int64>(sc, { _ => 0 })
    let coefArr = Array<Int64>(sc, { _ => 0 })
    let acc = Array<Int64>(Q, { _ => 0 })
    let kArr = Array<Int64>(Q, { _ => 0 })

    var subCount: Int64 = 0
    for (q in 0..Q) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let l = line[0]
        let r = line[1]
        let k0 = line[2] - 1
        kArr[q] = k0
        let m = mArr[k0]
        let st = startOf[k0]
        for (s in 0..m) {
            let id = st + s
            let rk = rankArr[id]
            let t = subCount
            subCount += 1
            nxt[t] = head[rk]
            head[rk] = t
            lArr[t] = l
            rArr[t] = r
            qidArr[t] = q
            coefArr[t] = (cArr[id] * inv100) % MOD
        }
    }

    let bit = Array<Int64>(n + 1, { _ => 0 })
    for (rk in 0..total) {
        var t = head[rk]
        while (t != -1) {
            let ssum = (bitSum(bit, rArr[t]) - bitSum(bit, lArr[t] - 1)) % MOD
            acc[qidArr[t]] = (acc[qidArr[t]] + coefArr[t] * ssum) % MOD
            t = nxt[t]
        }
        let id = perm[rk]
        bitAdd(bit, n, posArr[id] + 1, (cArr[id] * inv100) % MOD)
    }

    for (q in 0..Q) {
        var ans = (1 + acc[q] - gArr[kArr[q]]) % MOD
        if (ans < 0) {
            ans += MOD
        }
        println(ans)
    }
}
