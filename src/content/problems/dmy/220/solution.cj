import std.convert.*
import std.env.*

const MOD: Int64 = 998244353

// 快速幂，用于求模逆元
func power(a: Int64, e: Int64): Int64 {
    var base = a % MOD
    var exp = e
    var res: Int64 = 1
    while (exp > 0) {
        if (exp % 2 == 1) {
            res = res * base % MOD
        }
        base = base * base % MOD
        exp /= 2
    }
    return res
}

// 模乘：避免中间结果溢出
func mul(a: Int64, b: Int64): Int64 {
    return (a % MOD) * (b % MOD) % MOD
}

func solve(): Unit {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())

    let ns = Array<Int64>(t, { _ => 0 })
    var maxN: Int64 = 0
    for (i in 0..t) {
        let x = Int64.parse(reader.readln().getOrThrow())
        ns[i] = x
        if (x > maxN) {
            maxN = x
        }
    }

    // EGF: exp(x^2/1! + x^3/2! + x^4/3! + x^5/4!)，
    // f[n] = 2(n-1)f[n-2] + (3/2)(n-1)(n-2)f[n-3]
    //      + (2/3)(n-1)(n-2)(n-3)f[n-4]
    //      + (5/24)(n-1)(n-2)(n-3)(n-4)f[n-5]
    let c2 = mul(3, power(2, MOD - 2))
    let c3 = mul(2, power(3, MOD - 2))
    let c4 = mul(5, power(24, MOD - 2))

    let f = Array<Int64>(maxN + 1, { _ => 0 })
    f[0] = 1
    // f[1] = 0：一个人无法成组
    var n: Int64 = 2
    while (n <= maxN) {
        let nm1 = n - 1
        var s = mul(mul(2, nm1), f[n - 2])
        if (n >= 3) {
            s = (s + mul(mul(mul(c2, nm1), n - 2), f[n - 3])) % MOD
        }
        if (n >= 4) {
            s = (s + mul(mul(mul(mul(c3, nm1), n - 2), n - 3), f[n - 4])) % MOD
        }
        if (n >= 5) {
            s = (s + mul(mul(mul(mul(mul(c4, nm1), n - 2), n - 3), n - 4), f[n - 5])) % MOD
        }
        f[n] = s
        n += 1
    }

    for (i in 0..t) {
        println(f[ns[i]])
    }
}

main() {
    solve()
}
