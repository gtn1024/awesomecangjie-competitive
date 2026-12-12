import std.convert.*
import std.env.*

let MOD: Int64 = 1000000007

main(): Int64 {
    let reader = getStdIn()
    let l1 = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let n = l1[0]
    let m = l1[1]
    let aa = Array<Int64>(n + 1, { _ => 0 })
    let bb = Array<Int64>(n + 1, { _ => 0 })
    for (i in 1..=n) {
        let lr = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
        aa[i] = lr[0]
        bb[i] = lr[1]
    }
    var sz: Int64 = 1
    while (sz < n) {
        sz *= 2
    }
    let N2 = sz
    let ta = Array<Int64>(2 * N2, { _ => 1 })
    let tb = Array<Int64>(2 * N2, { _ => 0 })
    for (i in 1..=n) {
        ta[N2 + i - 1] = aa[i] % MOD
        tb[N2 + i - 1] = bb[i] % MOD
    }
    var p = N2 - 1
    while (p >= 1) {
        let la = ta[2 * p]
        let lb = tb[2 * p]
        let ra = ta[2 * p + 1]
        let rb = tb[2 * p + 1]
        ta[p] = ra * la % MOD
        tb[p] = (ra * lb % MOD + rb) % MOD
        p -= 1
    }
    func q(node: Int64, nl: Int64, nr: Int64, ql: Int64, qr: Int64): (Int64, Int64) {
        if (qr < nl || nr < ql) {
            return (1, 0)
        }
        if (ql <= nl && nr <= qr) {
            return (ta[node], tb[node])
        }
        let mid = (nl + nr) / 2
        let (la, lb) = q(2 * node, nl, mid, ql, qr)
        let (ra, rb) = q(2 * node + 1, mid + 1, nr, ql, qr)
        return (ra * la % MOD, (ra * lb % MOD + rb) % MOD)
    }
    for (_ in 0..m) {
        let lr = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
        let x = lr[0] % MOD
        let L = lr[1]
        let R = lr[2]
        let (A, B) = q(1, 1, N2, L, R)
        let ans = (A * x % MOD + B) % MOD
        println(ans)
    }
    return 0
}
