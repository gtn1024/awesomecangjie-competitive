import std.env.*
import std.convert.*

const MOD: Int64 = 998244353

func modPow(base: Int64, exponent: Int64): Int64 {
    var x = base
    var e = exponent
    var result: Int64 = 1
    while (e > 0) {
        if (e % 2 == 1) {
            result = result * x % MOD
        }
        x = x * x % MOD
        e /= 2
    }
    return result
}

func combination(n: Int64, k: Int64, fact: Array<Int64>, inverseFact: Array<Int64>): Int64 {
    if (k < 0 || k > n) {
        return 0
    }
    return fact[n] * inverseFact[k] % MOD * inverseFact[n - k] % MOD
}

main(): Int64 {
    let reader = getStdIn()
    let writer = getStdOut()
    let head = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = head[0]
    let k = head[1]

    var same: Int64 = 1
    for (i in 2..=n) {
        writer.writeln("? 1 ${i}")
        writer.flush()
        let response = Int64.parse(reader.readln().getOrThrow())
        if (response == -1) {
            return 0
        }
        if (response == 1) {
            same += 1
        }
    }

    let different = n - same
    let confused = if (same < different) { same } else { different }
    let smart = n - confused

    let fact = Array<Int64>(n + 1, { _ => 1 })
    for (i in 1..=n) {
        fact[i] = fact[i - 1] * i % MOD
    }
    let inverseFact = Array<Int64>(n + 1, { _ => 1 })
    inverseFact[n] = modPow(fact[n], MOD - 2)
    var i = n
    while (i > 0) {
        inverseFact[i - 1] = inverseFact[i] * i % MOD
        i -= 1
    }

    let powerOfTwo = Array<Int64>(n + 1, { _ => 1 })
    for (i in 1..=n) {
        powerOfTwo[i] = powerOfTwo[i - 1] * 2 % MOD
    }

    var lower: Int64 = 0
    if (k > smart) {
        lower = k - smart
    }
    let upper = if (confused < k) { confused } else { k }
    var answer: Int64 = 0
    for (chosenConfused in lower..=upper) {
        let chosenSmart = k - chosenConfused
        let finalConfused = confused - chosenConfused + chosenSmart
        let ways = combination(confused, chosenConfused, fact, inverseFact) *
            combination(smart, chosenSmart, fact, inverseFact) % MOD
        answer = (answer + ways * powerOfTwo[finalConfused]) % MOD
    }

    writer.writeln("! ${answer}")
    writer.flush()
    return 0
}
