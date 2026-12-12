import std.env.*
import std.convert.*

const MOD: Int64 = 998244353

main(): Int64 {
    let reader = getStdIn()
    let line = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let n = Int64.parse(line[0])
    let k = Int64.parse(line[1])
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    // C(m,2) = m*(m-1)/2, C(m,3) = m*(m-1)*(m-2)/6
    func c2(m0: Int64): Int64 {
        let m = m0 % MOD
        let res = (((m * ((m - 1 + MOD) % MOD)) % MOD) * 499122177) % MOD
        return res
    }
    func c3(m0: Int64): Int64 {
        let m = m0 % MOD
        let res = ((((((m * ((m - 1 + MOD) % MOD)) % MOD) * ((m - 2 + 2 * MOD) % MOD)) % MOD) * 166374059) % MOD)
        return res
    }

    // Counters within single copy:
    // gt[t]  = #{t'<t : a[t']>a[t]}
    // grt[t] = #{t'>t : a[t']>a[t]}
    // lrt[t] = #{t'>t : a[t']<a[t]}
    let nn = a.size
    var gt = Array<Int64>(nn, { _ => 0 })
    var lrt = Array<Int64>(nn, { _ => 0 })
    var t = 0
    while (t < nn) {
        var tp = 0
        while (tp < t) {
            if (a[tp] > a[t]) {
                gt[t] += 1
            }
            tp += 1
        }
        tp = t + 1
        while (tp < nn) {
            if (a[tp] < a[t]) {
                lrt[t] += 1
            }
            tp += 1
        }
        t += 1
    }

    var ans: Int64 = 0

    // Term 1: c1<c2<c3. Enumerate middle position t2.
    var distinctTriples: Int64 = 0
    t = 0
    while (t < nn) {
        var cntGt: Int64 = 0
        var cntLt: Int64 = 0
        var tp = 0
        while (tp < nn) {
            if (a[tp] > a[t]) {
                cntGt += 1
            } else if (a[tp] < a[t]) {
                cntLt += 1
            }
            tp += 1
        }
        distinctTriples += (cntGt * cntLt) % MOD
        t += 1
    }
    distinctTriples = distinctTriples % MOD
    ans = (ans + (c3(k) * distinctTriples) % MOD) % MOD

    // Term 2: c1<c2=c3. Enumerate t2 in the shared later copy.
    var term2sum: Int64 = 0
    var t2 = 0
    while (t2 < nn) {
        var cntGt2: Int64 = 0
        var tp = 0
        while (tp < nn) {
            if (a[tp] > a[t2]) {
                cntGt2 += 1
            }
            tp += 1
        }
        term2sum = (term2sum + (cntGt2 * lrt[t2]) % MOD) % MOD
        t2 += 1
    }
    ans = (ans + (c2(k) * term2sum) % MOD) % MOD

    // Term 3: c1=c2<c3. Enumerate t2 in the shared earlier copy.
    var term3sum: Int64 = 0
    var tmid = 0
    while (tmid < nn) {
        var cntLt2: Int64 = 0
        var tp = 0
        while (tp < nn) {
            if (a[tp] < a[tmid]) {
                cntLt2 += 1
            }
            tp += 1
        }
        term3sum = (term3sum + (gt[tmid] * cntLt2) % MOD) % MOD
        tmid += 1
    }
    ans = (ans + (c2(k) * term3sum) % MOD) % MOD

    // Term 4: c1=c2=c3. Enumerate middle position t2.
    var term4sum: Int64 = 0
    var tm = 0
    while (tm < nn) {
        term4sum = (term4sum + (gt[tm] * lrt[tm]) % MOD) % MOD
        tm += 1
    }
    ans = (ans + (k * term4sum) % MOD) % MOD

    println(ans)
    return 0
}
