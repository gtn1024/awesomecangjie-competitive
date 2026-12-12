import std.env.*
import std.convert.*
import std.collection.*

main() {
    let reader = getStdIn()
    let head = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = head[0]
    let q = head[1]
    let raw = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    // 去重得到 a 中的不同质数集合
    let pset = HashSet<Int64>()
    for (p in raw) {
        pset.add(p)
    }
    let m = pset.size
    var primes = Array<Int64>(m, { _ => 0 })
    var idx = 0
    for (p in pset) {
        primes[idx] = p
        idx = idx + 1
    }

    let LIMIT = 100000
    // good[x] = true 表示 x 是好数（x 仅由 a 中质数的非负次幂组成）
    var good = Array<Bool>(LIMIT + 1, { _ => false })
    good[1] = true
    // 前向递推：若 x 是好数，则 x*p（p 属于 a 的质数集合）也是好数
    for (x in 1..LIMIT + 1) {
        if (good[x]) {
            for (i in 0..m) {
                let p = primes[i]
                if (p > Int64(LIMIT)) {
                    continue
                }
                let nxt = x * p
                if (nxt <= Int64(LIMIT)) {
                    good[nxt] = true
                }
            }
        }
    }

    // 处理查询
    for (_ in 0..q) {
        let k = Int64.parse(reader.readln().getOrThrow())
        if (k >= 1 && k <= Int64(LIMIT) && good[k]) {
            println("YES")
        } else {
            println("NO")
        }
    }
}
