import std.convert.*
import std.sort.*
import std.collection.*
import std.env.*

const MOD: Int64 = 998244353

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    var a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    sort(a)
    let nn = n
    let maxA = a[0]
    let size = maxA + 1

    // 线性筛求莫比乌斯函数 mu，之后原地转成前缀和 M(x) = sum_{d<=x} mu(d)
    let mu = Array<Int32>(size, { _ => 0 })
    let isComp = Array<Bool>(size, { _ => false })
    let primes = ArrayList<Int64>()
    mu[1] = 1
    var i: Int64 = 2
    while (i <= maxA) {
        if (!isComp[i]) {
            primes.add(i)
            mu[i] = -1
        }
        var j = 0
        while (j < primes.size) {
            let p = primes[j]
            let t = i * p
            if (t > maxA) {
                break
            }
            isComp[t] = true
            if (i % p == 0) {
                mu[t] = 0
                break
            } else {
                mu[t] = -mu[i]
            }
            j = j + 1
        }
        i = i + 1
    }
    var k: Int64 = 1
    while (k <= maxA) {
        mu[k] = mu[k] + mu[k - 1]
        k = k + 1
    }

    // 对 d 分块：每块内所有 floor(A_i / d) 同时不变，用前缀和快速累加 mu
    var ans: Int64 = 0
    var d: Int64 = 1
    while (d <= maxA) {
        var r = maxA
        var prod: Int64 = 1
        var idx: Int64 = 0
        while (idx < nn) {
            let ai = a[idx]
            let q = ai / d
            prod = (prod * (q % MOD)) % MOD
            let rq = ai / q
            if (rq < r) {
                r = rq
            }
            idx = idx + 1
        }
        var ms: Int64 = Int64(mu[r]) - Int64(mu[d - 1])
        ms = ((ms % MOD) + MOD) % MOD
        ans = (ans + ms * prod) % MOD
        d = r + 1
    }

    println(ans)
}
