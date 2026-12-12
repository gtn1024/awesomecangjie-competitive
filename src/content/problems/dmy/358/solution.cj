import std.convert.*
import std.env.*
import std.collection.*

main() {
    let MAXN = 1000000
    let MAXZ = 10000
    // 最小质因子筛，用于分解 z
    let spf = Array<Int64>(MAXZ + 1, { _ => 0 })
    for (i in 2..(MAXZ + 1)) { spf[i] = i }
    var p0: Int64 = 2
    while (p0 * p0 <= MAXZ) {
        if (spf[p0] == p0) {
            var j = p0 * p0
            while (j <= MAXZ) {
                if (spf[j] == j) { spf[j] = p0 }
                j = j + p0
            }
        }
        p0 = p0 + 1
    }
    // diff[m]：满足 max(x, y, z) = m 的三元组个数
    let diff = Array<Int64>(MAXN + 2, { _ => 0 })
    for (z in 1..(MAXZ + 1)) {
        let z3 = z * z * z
        // 分解 z，指数乘以 3 得到 z^3 的质因子指数
        var t = z
        let pf = ArrayList<Int64>()
        let pe = ArrayList<Int64>()
        while (t > 1) {
            let p = spf[t]
            var e: Int64 = 0
            while (t % p == 0) {
                t = t / p
                e = e + 1
            }
            pf.add(p)
            pe.add(3 * e)
        }
        // 生成 z^3 的全部因子
        let factors = ArrayList<Int64>()
        factors.add(1)
        for (k in 0..pf.size) {
            let p = pf[k]
            let e3 = pe[k]
            let sz0 = factors.size
            var pk: Int64 = 1
            for (e2 in 1..(e3 + 1)) {
                pk = pk * p
                for (j in 0..sz0) {
                    factors.add(factors[j] * pk)
                }
            }
        }
        // x^2 - y^2 = (x-y)(x+y) = uv = z^3，u < v 即 y >= 1
        for (u in factors) {
            if (z3 / u <= u) { continue }
            let v = z3 / u
            if ((u + v) % 2 != 0) { continue }
            let x = (u + v) / 2
            if (x > MAXN) { continue }
            let m = if (x > z) { x } else { z }
            diff[m] = diff[m] + 1
        }
    }
    // 前缀和：ans[n] = 满足 x, y, z <= n 的三元组个数
    let ans = Array<Int64>(MAXN + 1, { _ => 0 })
    var acc: Int64 = 0
    for (n in 1..(MAXN + 1)) {
        acc = acc + diff[n]
        ans[n] = acc
    }
    let reader = getStdIn()
    let T = Int64.parse(reader.readln().getOrThrow())
    for (i in 0..T) {
        let n = Int64.parse(reader.readln().getOrThrow())
        println(ans[n])
    }
}
