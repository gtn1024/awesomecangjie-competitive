import std.convert.*
import std.collection.*
import std.env.*

const MOD: Int64 = 1000000007

func modpow(base0: Int64, exp0: Int64): Int64 {
    var base = base0 % MOD
    var exp = exp0
    var res: Int64 = 1
    while (exp > 0) {
        if ((exp & 1) == 1) {
            res = (res * base) % MOD
        }
        base = (base * base) % MOD
        exp = exp / 2
    }
    return res
}

// BIT 维护模意义下的加法
class BIT {
    let n: Int64
    let t: Array<Int64>
    public init(n: Int64) {
        this.n = n
        this.t = Array<Int64>(n + 1, { _ => 0 })
    }
    public func add(i: Int64, v: Int64): Unit {
        var idx = i
        while (idx <= n) {
            t[idx] = (t[idx] + v) % MOD
            idx += idx & (-idx)
        }
    }
    public func sum(i: Int64): Int64 {
        var res: Int64 = 0
        var idx = i
        while (idx > 0) {
            res = (res + t[idx]) % MOD
            idx -= idx & (-idx)
        }
        return res
    }
}

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let m = first[1]

    let a = Array<Int64>(n + 1, { _ => 0 })
    let arrLine = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var idx: Int64 = 1
    while (idx <= n) {
        a[idx] = arrLine[idx - 1]
        idx += 1
    }

    // 读取询问，按右端点分桶
    let ql = Array<Int64>(m, { _ => 0 })
    let qr = Array<Int64>(m, { _ => 0 })
    // bucket[r] = 以 r 为右端点的询问下标列表
    let bucket = Array<ArrayList<Int64>>(n + 1, { _ => ArrayList<Int64>() })
    var i: Int64 = 0
    while (i < m) {
        let q = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        ql[i] = q[0]
        qr[i] = q[1]
        bucket[qr[i]].add(i)
        i += 1
    }

    // 预处理 2 的幂
    let pw2 = Array<Int64>(n + 2, { _ => 0 })
    pw2[0] = 1
    var k: Int64 = 1
    while (k <= n + 1) {
        pw2[k] = (pw2[k - 1] * 2) % MOD
        k += 1
    }
    let inv2 = modpow(2, MOD - 2)
    let inv4 = (inv2 * inv2) % MOD

    let bitSum = BIT(n)
    let bitSq = BIT(n)
    let lastPos = HashMap<Int64, Int64>()

    let ans = Array<Int64>(m, { _ => 0 })

    var pos: Int64 = 1
    while (pos <= n) {
        let v = a[pos]
        let vm = v % MOD
        let vsq = (vm * vm) % MOD
        if (lastPos.contains(v)) {
            let lp = lastPos[v]
            bitSum.add(lp, MOD - vm)
            bitSq.add(lp, MOD - vsq)
        }
        bitSum.add(pos, vm)
        bitSq.add(pos, vsq)
        lastPos[v] = pos

        // 处理右端点为 pos 的所有询问
        let lst = bucket[pos]
        for (qi in lst) {
            let l = ql[qi]
            let len = pos - l + 1
            let s1 = ((bitSum.sum(pos) - bitSum.sum(l - 1)) % MOD + MOD) % MOD
            let s2 = ((bitSq.sum(pos) - bitSq.sum(l - 1)) % MOD + MOD) % MOD
            var g = (s1 * s1) % MOD
            g = (g + s2) % MOD
            // G = 2^(len-2) * g；用 2^len * inv4 代替 2^(len-2)，避免负指数
            let factor = (pw2[len] * inv4) % MOD
            g = (g * factor) % MOD
            ans[qi] = g
        }
        pos += 1
    }

    var j: Int64 = 0
    while (j < m) {
        println(ans[j])
        j += 1
    }
}
