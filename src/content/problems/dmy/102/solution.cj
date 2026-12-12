import std.convert.*
import std.env.*
import std.console.*

let MOD: Int64 = 998244353

func countWow(s: String): Int64 {
    let rs = s.toRuneArray()
    var cnt: Int64 = 0
    var i = 0
    while (i + 2 < rs.size) {
        if (rs[i] == r'w' && rs[i + 1] == r'o' && rs[i + 2] == r'w') {
            cnt = cnt + 1
        }
        i = i + 1
    }
    return cnt
}

// 跨过 A|B 分界线的 wow 个数：只统计窗口位置 0 和 1 起始的两种
func crossWow(u: String, v: String): Int64 {
    let ur = u.toRuneArray()
    let vr = v.toRuneArray()
    var cnt: Int64 = 0
    if (ur[0] == r'w' && ur[1] == r'o' && vr[0] == r'w') {
        cnt = cnt + 1
    }
    if (ur[1] == r'w' && vr[0] == r'o' && vr[1] == r'w') {
        cnt = cnt + 1
    }
    return cnt
}

func suf2(s: String): String {
    let rs = s.toRuneArray()
    let b = StringBuilder()
    b.append(rs[rs.size - 2])
    b.append(rs[rs.size - 1])
    return b.toString()
}

func pre3(s: String): String {
    let rs = s.toRuneArray()
    let b = StringBuilder()
    b.append(rs[0])
    b.append(rs[1])
    b.append(rs[2])
    return b.toString()
}

func matMul(a: Array<Array<Int64>>, b: Array<Array<Int64>>): Array<Array<Int64>> {
    var r = Array<Array<Int64>>(3, { _ => Array<Int64>(3, { _ => 0 }) })
    for (i in 0..3) {
        for (k in 0..3) {
            let aik = a[i][k]
            if (aik == 0) {
                continue
            }
            for (j in 0..3) {
                r[i][j] = (r[i][j] + aik * b[k][j]) % MOD
            }
        }
    }
    return r
}

func matPow(a: Array<Array<Int64>>, e: Int64): Array<Array<Int64>> {
    var base = a
    var ex = e
    var res = Array<Array<Int64>>(3, { _ => Array<Int64>(3, { _ => 0 }) })
    for (i in 0..3) {
        res[i][i] = 1
    }
    while (ex > 0) {
        if (ex % 2 == 1) {
            res = matMul(res, base)
        }
        base = matMul(base, base)
        ex = ex / 2
    }
    return res
}

// 转移矩阵 [f_{i+1}, f_i, 1]^T = A(c) * [f_i, f_{i-1}, 1]^T
func makeA(c: Int64): Array<Array<Int64>> {
    var a = Array<Array<Int64>>(3, { _ => Array<Int64>(3, { _ => 0 }) })
    a[0][0] = 1
    a[0][1] = 1
    a[0][2] = c % MOD
    a[1][0] = 1
    a[2][2] = 1
    return a
}

func solve(n: Int64, s1: String, s2: String): Int64 {
    if (s1.size + s2.size == 0) {
        return 0
    }
    let s3 = s1 + s2
    let s4 = s2 + s3
    let s5 = s3 + s4
    let s6 = s4 + s5
    let s7 = s5 + s6
    let s8 = s6 + s7
    let f3 = countWow(s3)
    let f4 = countWow(s4)
    let f5 = countWow(s5)
    let f6 = countWow(s6)
    let f7 = countWow(s7)
    let f8 = countWow(s8)
    if (n == 3) { return f3 % MOD }
    if (n == 4) { return f4 % MOD }
    if (n == 5) { return f5 % MOD }
    if (n == 6) { return f6 % MOD }
    if (n == 7) { return f7 % MOD }
    if (n == 8) { return f8 % MOD }
    // n >= 9：suf2(S_j) = suf2(S6) 对所有 j >= 7 成立；
    // pre3 按奇偶交替：奇数 i 用 pre3(S7)，偶数 i 用 pre3(S6)
    let su = suf2(s6)
    let c9 = crossWow(su, pre3(s6))
    let c10 = crossWow(su, pre3(s7))
    let a9 = makeA(c9)
    let a10 = makeA(c10)
    let d = matMul(a10, a9)
    let k = n - 8
    let m = k / 2
    var p = matPow(d, m)
    if (k % 2 == 1) {
        p = matMul(a9, p)
    }
    let f8m = f8 % MOD
    let f7m = f7 % MOD
    let ans = (p[0][0] * f8m + p[0][1] * f7m + p[0][2]) % MOD
    return ans
}

main() {
    let reader = Console.stdIn
    let t = Int64.parse(reader.readln().getOrThrow())
    for (tc in 0..t) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let n = Int64.parse(parts[0])
        let s1 = parts[1]
        let s2 = parts[2]
        println(solve(n, s1, s2))
    }
}
