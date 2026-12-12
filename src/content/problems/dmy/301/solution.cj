import std.env.*
import std.convert.*

const MOD: Int64 = 998244353

// 矩阵乘法 a*b (n*n)，元素模 MOD
func matmul(a: Array<Array<Int64>>, b: Array<Array<Int64>>, n: Int64): Array<Array<Int64>> {
    var c = Array<Array<Int64>>(n, { _ => Array<Int64>(n, { _ => 0 }) })
    for (i in 0..n) {
        for (k in 0..n) {
            var aik = a[i][k]
            if (aik == 0) {
                continue
            }
            for (j in 0..n) {
                c[i][j] = (c[i][j] + aik * b[k][j]) % MOD
            }
        }
    }
    return c
}

// 矩阵快速幂 a^e（n*n），单位矩阵
func matpow(a: Array<Array<Int64>>, e0: Int64, n: Int64): Array<Array<Int64>> {
    var result = Array<Array<Int64>>(n, { i =>
        Array<Int64>(n, { j =>
            var x: Int64 = 0
            if (i == j) {
                x = 1
            }
            x
        })
    })
    var base = a
    var e = e0
    while (e > 0) {
        if ((e & 1) == 1) {
            result = matmul(result, base, n)
        }
        base = matmul(base, base, n)
        e = e / 2
    }
    return result
}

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

main() {
    let reader = getStdIn()
    let header = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = header[0]
    let m = header[1]
    let k = header[2]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    let nn = n

    var eu = Array<Int64>(m, { _ => 0 })
    var ev = Array<Int64>(m, { _ => 0 })
    var deg = Array<Int64>(nn, { _ => 0 })
    var mi: Int64 = 0
    while (mi < m) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let u = line[0] - 1
        let v = line[1] - 1
        eu[mi] = u
        ev[mi] = v
        deg[u] += 1
        deg[v] += 1
        mi += 1
    }

    // 转移矩阵 T：T[i][j] = 1/d_j if 边(i,j)，表示一秒后 j 的权值流向 i 的比例
    var T = Array<Array<Int64>>(nn, { _ => Array<Int64>(nn, { _ => 0 }) })
    for (idx in 0..m) {
        let u = eu[idx]
        let v = ev[idx]
        let inv = modpow(deg[u], MOD - 2)
        T[v][u] = (T[v][u] + inv) % MOD
        let inv2 = modpow(deg[v], MOD - 2)
        T[u][v] = (T[u][v] + inv2) % MOD
    }

    let Tk = matpow(T, k, nn)

    // 结果向量 r = Tk * a，算出每个答案直接输出
    for (i in 0..nn) {
        var sum: Int64 = 0
        for (j in 0..nn) {
            sum = (sum + Tk[i][j] * a[j]) % MOD
        }
        print(sum)
        if (i + 1 < nn) {
            print(" ")
        }
    }
    println()
}
