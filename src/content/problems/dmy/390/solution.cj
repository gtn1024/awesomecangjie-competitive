import std.convert.*
import std.env.*

let MOD: Int64 = 998244353

// 2x2 矩阵乘法，按行存储 [a00, a01, a10, a11]
func matMul(x: Array<Int64>, y: Array<Int64>): Array<Int64> {
    let r = Array<Int64>(4, { _ => 0 })
    r[0] = (x[0] * y[0] + x[1] * y[2]) % MOD
    r[1] = (x[0] * y[1] + x[1] * y[3]) % MOD
    r[2] = (x[2] * y[0] + x[3] * y[2]) % MOD
    r[3] = (x[2] * y[1] + x[3] * y[3]) % MOD
    return r
}

// 计算转移矩阵 [[0,1],[1,1]] 的 e 次幂
func matPow(e: Int64): Array<Int64> {
    var res: Array<Int64> = [1, 0, 0, 1]
    var base: Array<Int64> = [0, 1, 1, 1]
    var k = e
    while (k > 0) {
        if (k % 2 == 1) {
            res = matMul(res, base)
        }
        base = matMul(base, base)
        k = k / 2
    }
    return res
}

main() {
    let reader = getStdIn()
    let inp = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let a = inp[0]
    let b = inp[1]
    let n = inp[2]

    // f_n = (a!)^x * (b!)^y，x、y 满足斐波那契式递推，用矩阵快速幂求第 n 项
    let m = matPow(n - 1)
    let x = m[0]
    let y = m[2]

    // 埃氏筛筛出 max(a, b) 内的质数
    let lim = if (a > b) { a } else { b }
    let isPrime = Array<Bool>(lim + 1, { _ => true })
    isPrime[0] = false
    if (lim >= 1) {
        isPrime[1] = false
    }
    var i: Int64 = 2
    while (i * i <= lim) {
        if (isPrime[i]) {
            var j = i * i
            while (j <= lim) {
                isPrime[j] = false
                j += i
            }
        }
        i += 1
    }

    var ans: Int64 = 1
    for (p in 2..(lim + 1)) {
        if (!isPrime[p]) {
            continue
        }
        // v_p(a!) 与 v_p(b!)
        var va: Int64 = 0
        var t = a
        while (t >= p) {
            t = t / p
            va += t
        }
        var vb: Int64 = 0
        t = b
        while (t >= p) {
            t = t / p
            vb += t
        }
        // 因子数 = prod_p (va * x + vb * y + 1)
        ans = ans * ((va * x + vb * y + 1) % MOD) % MOD
    }
    println(ans)
}
