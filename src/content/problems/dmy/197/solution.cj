import std.convert.*
import std.collection.*
import std.env.*

const MOD: Int64 = 998244353

func powMod(a: Int64, e: Int64): Int64 {
    var base = a % MOD
    var exp = e
    var res: Int64 = 1
    while (exp > 0) {
        if ((exp & 1) != 0) {
            res = res * base % MOD
        }
        base = base * base % MOD
        exp >>= 1
    }
    return res
}

func popcount(x: Int64): Int64 {
    var c: Int64 = 0
    var t = x
    while (t > 0) {
        if ((t & 1) != 0) {
            c += 1
        }
        t >>= 1
    }
    return c
}

func matVecMul(mat: Array<Array<Int64>>, x: Array<Int64>): Array<Int64> {
    let sz = mat.size
    var res = Array<Int64>(sz, { _ => 0 })
    for (i in 0..sz) {
        var s: Int64 = 0
        let row = mat[i]
        for (j in 0..sz) {
            if (row[j] != 0) {
                s = (s + row[j] * x[j]) % MOD
            }
        }
        res[i] = s
    }
    return res
}

func matMul(a: Array<Array<Int64>>, b: Array<Array<Int64>>): Array<Array<Int64>> {
    let sz = a.size
    var c = Array<Array<Int64>>(sz, { _ => Array<Int64>(sz, { _ => 0 }) })
    for (i in 0..sz) {
        let ai = a[i]
        let ci = c[i]
        for (k in 0..sz) {
            let aik = ai[k]
            if (aik != 0) {
                let bk = b[k]
                for (j in 0..sz) {
                    if (bk[j] != 0) {
                        ci[j] = (ci[j] + aik * bk[j]) % MOD
                    }
                }
            }
        }
    }
    return c
}

func solve() {
    let reader = getStdIn()
    let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = parts[0]
    let m = parts[1]
    let k = parts[2]

    // 枚举一列中染成颜色 1 的位置集合（不能有相邻格子），mask 的二进制位即位置
    let maxMask = Int64(1) << n
    var masks = ArrayList<Int64>()
    var idx = HashMap<Int64, Int64>()
    for (mask in 0..maxMask) {
        if ((mask & (mask << 1)) == 0) {
            let id = Int64(masks.size)
            masks.add(mask)
            idx[mask] = id
        }
    }
    let N = masks.size
    let SZ = 2 * N

    let km1 = (k - 1) % MOD
    var w = Array<Int64>(N, { _ => 0 })
    var pc = Array<Int64>(N, { _ => 0 })
    for (i in 0..N) {
        pc[i] = popcount(masks[i])
        w[i] = powMod(km1, n - pc[i])
    }

    // 增广矩阵：状态向量 [f; g]，f 为方案数，g 为颜色 1 出现次数之和
    // 相邻两列 mask a、b 需满足 a & b == 0
    var M = Array<Array<Int64>>(SZ, { _ => Array<Int64>(SZ, { _ => 0 }) })
    for (a in 0..N) {
        for (b in 0..N) {
            if ((masks[a] & masks[b]) == 0) {
                let t = w[b]
                M[b][a] = t
                M[N + b][N + a] = t
                M[N + b][a] = (M[N + b][a] + t * pc[b]) % MOD
            }
        }
    }

    // 初始状态：第 0 列之前视为空 mask（与任何 mask 都兼容）
    var x = Array<Int64>(SZ, { _ => 0 })
    let zid = idx[Int64(0)]
    x[zid] = 1

    var e = m
    while (e > 0) {
        if ((e & 1) != 0) {
            x = matVecMul(M, x)
        }
        M = matMul(M, M)
        e >>= 1
    }

    var ans: Int64 = 0
    for (b in 0..N) {
        ans = (ans + x[N + b]) % MOD
    }
    println(ans)
}

main() {
    solve()
}
