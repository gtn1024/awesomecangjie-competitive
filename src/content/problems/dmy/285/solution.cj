import std.env.*
import std.convert.*

let MOD: Int64 = 1000000007

// 树状数组，支持区间加、单点查询（差分实现，全程取模）
class Fenwick {
    var n: Int64
    var bit: Array<Int64>

    init(n: Int64) {
        this.n = n
        bit = Array<Int64>(n + 2, { _ => 0 })
    }

    func add(pos: Int64, v: Int64): Unit {
        var p = pos
        while (p <= n) {
            bit[p] = (bit[p] + v) % MOD
            p += p & (-p)
        }
    }

    func rangeAdd(l: Int64, r: Int64, v: Int64): Unit {
        add(l, v)
        add(r + 1, (MOD - v) % MOD)
    }

    func query(pos: Int64): Int64 {
        var p = pos
        var s: Int64 = 0
        while (p > 0) {
            s = (s + bit[p]) % MOD
            p -= p & (-p)
        }
        return s
    }
}

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let m = first[1]
    let q = first[2]

    let typ = Array<Int64>(m + 2, { _ => 0 })
    let ml = Array<Int64>(m + 2, { _ => 0 })
    let mr = Array<Int64>(m + 2, { _ => 0 })
    let mx = Array<Int64>(m + 2, { _ => 0 })

    for (i in 1..=m) {
        let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        typ[i] = a[0]
        ml[i] = a[1]
        mr[i] = a[2]
        if (a[0] == 1) {
            mx[i] = a[3]
        }
    }

    // 指令直接执行产生的次数（差分数组）
    let directDiff = Array<Int64>(m + 2, { _ => 0 })
    for (_ in 1..=q) {
        let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        directDiff[a[0]] = (directDiff[a[0]] + 1) % MOD
        directDiff[a[1] + 1] = (directDiff[a[1] + 1] + MOD - 1) % MOD
    }

    let dir = Array<Int64>(m + 2, { _ => 0 })
    var acc: Int64 = 0
    for (i in 1..=m) {
        acc = (acc + directDiff[i]) % MOD
        dir[i] = acc
    }

    // 机器只会调用编号比自己小的机器，按编号从大到小处理：
    // cnt[i] = 直接执行次数 + 所有编号更大的调用机器传给它的次数（树状数组区间加累计）
    let fw = Fenwick(m)
    var boxDiff = Array<Int64>(n + 2, { _ => 0 })
    var i = m
    while (i >= 1) {
        let cnt = (dir[i] + fw.query(i)) % MOD
        if (typ[i] == 1) {
            let add = (cnt * (mx[i] % MOD)) % MOD
            boxDiff[ml[i]] = (boxDiff[ml[i]] + add) % MOD
            boxDiff[mr[i] + 1] = (boxDiff[mr[i] + 1] + MOD - add) % MOD
        } else {
            fw.rangeAdd(ml[i], mr[i], cnt)
        }
        i -= 1
    }

    var cur: Int64 = 0
    for (i in 1..=n) {
        cur = (cur + boxDiff[i]) % MOD
        if (i > 1) {
            print(" ")
        }
        print(cur)
    }
    println()
}
