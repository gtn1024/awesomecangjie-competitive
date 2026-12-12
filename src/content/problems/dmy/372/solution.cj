import std.env.*
import std.convert.*

const MOD: Int64 = 998244353

func power(a: Int64, b: Int64): Int64 {
    var res: Int64 = 1
    var base = a % MOD
    var e = b
    while (e > 0) {
        if (e % 2 == 1) {
            res = res * base % MOD
        }
        base = base * base % MOD
        e = e / 2
    }
    return res
}

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow().split(" ", removeEmpty: true)[0])
    let nn = n
    let f = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    // 逆元 inv[1..n]
    let inv = Array<Int64>(nn + 1, { _ => 0 })
    for (i in 1..nn + 1) {
        inv[i] = power(i, MOD - 2)
    }

    // acc[v][k]：子树 v 内的边的方案中，sz_v = k 的方案的
    // ∏_{u ∈ sub(v) \ {v}} inv(sz_u) 之和；acc[v][0] 不使用
    let acc = Array<Array<Int64>>(nn + 1, { _ => Array<Int64>(2, { _ => 0 }) })
    for (i in 1..nn + 1) {
        acc[i][1] = 1
    }

    // f_i < i，编号从大到小处理，处理到 v 时其所有儿子（编号更大）已并入
    var i = nn
    while (i >= 1) {
        let cur = acc[i]
        if (i >= 2) {
            // g = Σ_j acc[i][j] * inv(j)，删边分支的整体因子
            var g: Int64 = 0
            for (j in 1..cur.size) {
                g = (g + cur[j] * inv[j]) % MOD
            }
            let parent = f[i - 2]
            let old = acc[parent]
            let oldSz = old.size - 1
            let curSz = cur.size - 1
            let ndp = Array<Int64>(oldSz + curSz + 1, { _ => 0 })
            // 删边 (parent, i)：sz 不变，乘 g
            for (k in 1..old.size) {
                ndp[k] = old[k] * g % MOD
            }
            // 保边 (parent, i)：sz 累加 j，且补上 inv(j) 因子
            for (k in 1..old.size) {
                for (j in 1..cur.size) {
                    ndp[k + j] = (ndp[k + j] + old[k] * cur[j] % MOD * inv[j]) % MOD
                }
            }
            acc[parent] = ndp
            acc[i] = Array<Int64>(2, { _ => 0 })
        }
        i -= 1
    }

    // f1 = Σ_k acc[1][k] * inv(k)，答案 = n! * f1
    var f1: Int64 = 0
    let root = acc[1]
    for (k in 1..root.size) {
        f1 = (f1 + root[k] * inv[k]) % MOD
    }
    var fact: Int64 = 1
    for (x in 2..nn + 1) {
        fact = fact * x % MOD
    }
    println(fact * f1 % MOD)
}
