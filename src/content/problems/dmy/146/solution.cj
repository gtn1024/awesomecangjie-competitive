import std.env.*
import std.convert.*

// Random pairing of the 2n rope ends, counted by the number of cycles the
// resulting loops form. Sequential view: repeatedly take the smallest
// unmatched end and pair it with a uniform random remaining end. Each
// currently open chain (a path of ropes already linked) has exactly two free
// ends, so the process state is only the number m of open chains.
//   - pair the two ends of the same chain: it closes into one cycle (1 way);
//   - pair with an end of another chain: the two chains merge (2m-2 ways).
// Let h[m][c] be the number of pairings of the remaining ends that yield
// exactly c more cycles. Then h[m][c] = h[m-1][c-1] + (2m-2) * h[m-1][c],
// h[0][0] = 1. Total pairings = (2n-1)!!, and answer for k cycles is
// h[n][k] / (2n-1)!! mod 998244353.

func powmod(a: Int64, e: Int64, m: Int64): Int64 {
    var res: Int64 = 1
    var base = a % m
    var exp = e
    while (exp > 0) {
        if (exp % 2 == 1) {
            res = res * base % m
        }
        base = base * base % m
        exp = exp / 2
    }
    return res
}

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let MOD: Int64 = 998244353
    let nn = n
    var h = Array<Int64>(nn + 1, { _ => 0 })
    h[0] = 1
    var m: Int64 = 1
    while (m <= nn) {
        var c = m
        while (c >= 1) {
            h[c] = (h[c - 1] + h[c] * (2 * m - 2) % MOD) % MOD
            c -= 1
        }
        h[0] = 0
        m += 1
    }
    var total: Int64 = 1
    var i: Int64 = 1
    while (i <= 2 * nn - 1) {
        total = total * i % MOD
        i += 2
    }
    let invTotal = powmod(total, MOD - 2, MOD)
    var k: Int64 = 1
    while (k <= nn) {
        let prob = h[k] * invTotal % MOD
        if (k > 1) {
            print(" ")
        }
        print(prob)
        k += 1
    }
    println()
}
