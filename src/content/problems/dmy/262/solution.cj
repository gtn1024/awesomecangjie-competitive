import std.convert.*
import std.env.*

let MOD: Int64 = 998244353

main() {
    let reader = getStdIn()
    let input = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = input[0]
    let m = input[1]

    // 模逆元 inv[1..m]
    let inv = Array<Int64>(m + 1, { _ => 0 })
    if (m >= 1) {
        inv[1] = 1
    }
    var i: Int64 = 2
    while (i <= m) {
        inv[i] = (MOD - (MOD / i) * inv[MOD % i] % MOD) % MOD
        i += 1
    }

    // choose[r] = C(n + r - 1, r)，即 (1 - x)^(-n) 的 x^r 系数
    let nMod = n % MOD
    let choose = Array<Int64>(m + 1, { _ => 0 })
    choose[0] = 1
    i = 1
    while (i <= m) {
        choose[i] = choose[i - 1] * ((nMod + i - 1) % MOD) % MOD * inv[i] % MOD
        i += 1
    }

    var answer: Int64 = 0
    if (n >= m) {
        // 逆序对生成函数为 ∏_{i=1}^n (1 - x^i) / (1 - x)^n。
        // n >= m 时乘积截断到 x^m 与无穷乘积一致，用欧拉五边形数定理展开。
        answer = choose[m]
        var k: Int64 = 1
        while (true) {
            let first = k * (3 * k - 1) / 2
            if (first > m) {
                break
            }
            let positive = (k & 1) == 0
            let t1 = choose[m - first]
            if (positive) {
                answer = (answer + t1) % MOD
            } else {
                answer = (answer - t1 + MOD) % MOD
            }
            let second = k * (3 * k + 1) / 2
            if (second <= m) {
                let t2 = choose[m - second]
                if (positive) {
                    answer = (answer + t2) % MOD
                } else {
                    answer = (answer - t2 + MOD) % MOD
                }
            }
            k += 1
        }
    } else {
        // n < m：先求有限乘积 g = ∏_{i=1}^n (1 - x^i) 截断到 x^m，
        // 再与 (1 - x)^(-n) 的系数做点积。
        var g = Array<Int64>(m + 1, { _ => 0 })
        g[0] = 1
        var i2: Int64 = 1
        while (i2 <= n) {
            var d: Int64 = m
            while (d >= i2) {
                var v = g[d] - g[d - i2]
                if (v < 0) {
                    v += MOD
                }
                g[d] = v
                d -= 1
            }
            i2 += 1
        }
        var r: Int64 = 0
        while (r <= m) {
            answer = (answer + g[r] * choose[m - r]) % MOD
            r += 1
        }
    }

    println(answer)
}
