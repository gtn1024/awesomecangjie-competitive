import std.convert.*
import std.env.*

const MOD: Int64 = 998244353

func powmod(a: Int64, e: Int64): Int64 {
    var base = a % MOD
    var exp = e
    var res: Int64 = 1
    while (exp > 0) {
        if ((exp & 1) == 1) {
            res = res * base % MOD
        }
        base = base * base % MOD
        exp >>= 1
    }
    return res
}

// 并查集，数组按 base 偏移存放某一颜色对应的父指针
func find(fa: Array<Int64>, base: Int64, r: Int64): Int64 {
    var cur = r
    while (fa[base + cur] != cur) {
        cur = fa[base + cur]
    }
    var w = r
    while (fa[base + w] != w) {
        let nx = fa[base + w]
        fa[base + w] = cur
        w = nx
    }
    return cur
}

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    if (n == 1) {
        println("1")
        return
    }
    let eu = Array<Int64>(n, { _ => 0 })
    let ev = Array<Int64>(n, { _ => 0 })
    let ec = Array<Int64>(n, { _ => 0 })
    for (i in 1..n) {
        let p = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        eu[i] = p[0]
        ev[i] = p[1]
        ec[i] = p[2]
    }
    let x = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    // 真实森林的并查集
    let far = Array<Int64>(n + 1, { _ => 0 })
    let szr = Array<Int64>(n + 1, { _ => 1 })
    // 每种颜色一个并查集：只含非该颜色的边
    let fc = Array<Int64>(11 * (n + 1), { _ => 0 })
    let szc = Array<Int64>(11 * (n + 1), { _ => 1 })
    for (i in 1..(n + 1)) {
        far[i] = i
        for (d in 1..11) {
            fc[d * (n + 1) + i] = i
        }
    }

    let ansArr = Array<Int64>(n, { _ => 1 })
    var ans: Int64 = 1
    var k = n - 2
    while (k >= 0) {
        let e = x[k]
        let u = eu[e]
        let v = ev[e]
        let c = ec[e]
        let ra = find(far, 0, u)
        let rb = find(far, 0, v)
        let P = szr[ra] * szr[rb]
        for (d in 1..11) {
            var dn: Int64 = 0
            if (d == c) {
                dn = P
            } else {
                let base = d * (n + 1)
                let da = find(fc, base, u)
                let db = find(fc, base, v)
                let newPairs = szc[base + da] * szc[base + db]
                if (szc[base + da] < szc[base + db]) {
                    fc[base + da] = db
                    szc[base + db] = szc[base + db] + szc[base + da]
                } else {
                    fc[base + db] = da
                    szc[base + da] = szc[base + da] + szc[base + db]
                }
                dn = P - newPairs
            }
            if (dn > 0) {
                ans = ans * powmod(d, dn) % MOD
            }
        }
        // 真实并查集合并
        if (szr[ra] < szr[rb]) {
            far[ra] = rb
            szr[rb] = szr[rb] + szr[ra]
        } else {
            far[rb] = ra
            szr[ra] = szr[ra] + szr[rb]
        }
        ansArr[k] = ans
        k -= 1
    }

    for (i in 0..n) {
        if (i > 0) {
            print(" ")
        }
        print(ansArr[i])
    }
    println()
}
