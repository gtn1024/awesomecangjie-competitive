import std.convert.*
import std.env.*

let p: Int64 = 998244353

func powMod(a: Int64, e: Int64): Int64 {
    var base = a % p
    var exp = e
    var res: Int64 = 1
    while (exp > 0) {
        if (exp % 2 == 1) {
            res = (res * base) % p
        }
        base = (base * base) % p
        exp = exp / 2
    }
    return res
}

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    // find largest b such that 2^b - 1 <= n, i.e. full batches are 1..b
    var b: Int64 = 0
    var pow2: Int64 = 1 // 2^b
    while (pow2 - 1 <= n) {
        b = b + 1
        pow2 = pow2 * 2
    }
    b = b - 1
    // now 2^b - 1 <= n < 2^(b+1) - 1
    // full batches count = b, gems = 2^b - 1
    var ans: Int64 = 0
    // sum over i = 1..b of energy of batch i
    // batch i: positions 2^(i-1) .. 2^i - 1, level i, count 2^(i-1)
    // position sum = (2^(i-1) + 2^i - 1) * 2^(i-1) / 2
    // energy = 2 * i * positionSum
    var i: Int64 = 1
    while (i <= b) {
        let powIm1 = powMod(2, i - 1) // 2^(i-1) mod p
        let powI = (powIm1 * 2) % p   // 2^i mod p
        // position sum = (2^(i-1) + 2^i - 1) * 2^(i-1) / 2
        let first = powIm1
        let last = (powI - 1 + p) % p
        let s = (first + last) % p
        let cnt = powIm1
        let inv2 = (p + 1) / 2 // inverse of 2 mod p
        let posSum = (((s * cnt) % p) * inv2) % p
        let two: Int64 = 2
        let energy = (((two * (i % p)) % p) * posSum) % p
        ans = (ans + energy) % p
        i = i + 1
    }
    // full gems before batch b+1 = 2^b - 1 (b <= 40, safe as integer)
    var fullGems: Int64 = 1
    var j: Int64 = 0
    while (j < b) {
        fullGems = fullGems * 2
        j = j + 1
    }
    fullGems = fullGems - 1
    let r = n - fullGems
    if (r > 0) {
        let level = b + 1
        // positions 2^b .. 2^b + r - 1, level b+1
        let powB = powMod(2, b) // 2^b mod p
        // position sum = (2^b + 2^b + r - 1) * r / 2
        let lastMod = (powB + (r % p) % p - 1 + p) % p
        let s = (powB + lastMod) % p
        let inv2 = (p + 1) / 2
        let posSum = (((s * (r % p)) % p) * inv2) % p
        let two: Int64 = 2
        let energy = (((two * (level % p)) % p) * posSum) % p
        ans = (ans + energy) % p
    }
    println(ans)
}
