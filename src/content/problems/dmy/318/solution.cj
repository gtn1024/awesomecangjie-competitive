import std.console.*
import std.convert.*
import std.collection.*

// 听取蛙声一片3: count subsets S of divisors of n whose lcm == n.
// n = prod p_i^a_i. IE over primes that fail to reach max exponent.
// Answer = sum over T subset of primes (-1)^|T| * 2^(prod_{i in T} a_i * prod_{i notin T} (a_i+1))

// Trial division is fine for n <= 1e9.

func powMod(base: Int64, exp: Int64, mod: Int64): Int64 {
    var b = base % mod
    if (b < 0) {
        b = b + mod
    }
    var e = exp
    var result: Int64 = 1
    while (e > 0) {
        if ((e & 1) == 1) {
            result = (result * b) % mod
        }
        b = (b * b) % mod
        e = e >> 1
    }
    return result
}

func factorize(n0: Int64): ArrayList<Int64> {
    // returns list of distinct prime exponents a_i (>=1)
    var n = n0
    let result = ArrayList<Int64>()
    var d: Int64 = 2
    while (d * d <= n) {
        if (n % d == 0) {
            var cnt: Int64 = 0
            while (n % d == 0) {
                cnt = cnt + 1
                n = n / d
            }
            result.add(cnt)
        }
        d = d + 1
    }
    if (n > 1) {
        result.add(Int64(1))
    }
    return result
}

main() {
    let reader = Console.stdIn
    let n = Int64.parse(reader.readln().getOrThrow())
    let MOD: Int64 = 998244353
    let TWO: Int64 = 2

    let exps = factorize(n)
    let k = exps.size

    var answer: Int64 = 0
    let total = 1 << k
    var mask = 0
    while (mask < total) {
        // count bits in mask = number of primes in T
        var bits: Int64 = 0
        var mm = mask
        while (mm > 0) {
            bits = bits + Int64(mm & 1)
            mm = mm >> 1
        }
        // exponent = prod_{i in T} a_i * prod_{i not in T} (a_i+1)
        var exponent: Int64 = 1
        var i = 0
        while (i < k) {
            if (((mask >> i) & 1) == 1) {
                exponent = exponent * exps[i]
            } else {
                exponent = exponent * (exps[i] + 1)
            }
            i = i + 1
        }
        var term = powMod(TWO, exponent, MOD)
        if (bits % 2 == 0) {
            answer = (answer + term) % MOD
        } else {
            answer = (answer - term + MOD) % MOD
        }
        mask = mask + 1
    }

    println(answer)
}
