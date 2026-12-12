import std.collection.ArrayList
import std.console.*
import std.convert.*

main(): Int64 {
    let MOD: Int64 = 998244353
    let reader = Console.stdIn
    let n = Int64.parse(reader.readln().getOrThrow())

    // 欧拉函数 phi(x)
    func phi(x: Int64): Int64 {
        var r = x
        var t = x
        var p: Int64 = 2
        while (p * p <= t) {
            if (t % p == 0) {
                r = r / p * (p - 1)
                while (t % p == 0) {
                    t = t / p
                }
            }
            p += 1
        }
        if (t > 1) {
            r = r / t * (t - 1)
        }
        return r
    }

    // 最大公约数
    func gcd(a: Int64, b: Int64): Int64 {
        var x = a
        var y = b
        while (y != 0) {
            let t = x % y
            x = y
            y = t
        }
        return x
    }

    // 枚举 N 的所有因数 d，并记录 f[d] = phi(N/d) = gcd(i,N)=d 的 i 个数
    let divs = ArrayList<Int64>()
    let fs = ArrayList<Int64>()
    var d: Int64 = 1
    while (d * d <= n) {
        if (n % d == 0) {
            divs.add(d)
            fs.add(phi(n / d) % MOD)
            if (d != n / d) {
                divs.add(n / d)
                fs.add(phi(d) % MOD)
            }
        }
        d += 1
    }

    // 答案 = sum_{d1,d2 | N} gcd(d1,d2) * f[d1] * f[d2] (mod MOD)
    var ans: Int64 = 0
    let m = divs.size
    var i = 0
    while (i < m) {
        var j = 0
        while (j < m) {
            let g = gcd(divs[i], divs[j])
            // 三个数相乘可能溢出，分步取模
            ans = (ans + g % MOD * (fs[i] * fs[j] % MOD)) % MOD
            j += 1
        }
        i += 1
    }
    println(ans)
    return 0
}
