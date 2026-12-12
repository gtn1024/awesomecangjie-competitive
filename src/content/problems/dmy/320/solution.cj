import std.env.*
import std.convert.*

let MOD: Int64 = 619941783

func inverse(value: Int64): Int64 {
    var a = value
    var b = MOD
    var x0: Int64 = 1
    var x1: Int64 = 0
    while (b != 0) {
        let quotient = a / b
        let nextA = a % b
        let nextX = x0 - quotient * x1
        a = b
        b = nextA
        x0 = x1
        x1 = nextX
    }
    var result = x0 % MOD
    if (result < 0) {
        result += MOD
    }
    return result
}

func power(base: Int64, exponent: Int64): Int64 {
    var a = base
    var e = exponent
    var result: Int64 = 1
    while (e > 0) {
        if (e % 2 == 1) {
            result = result * a % MOD
        }
        a = a * a % MOD
        e /= 2
    }
    return result
}

main() {
    let reader = getStdIn()
    let input = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = input[0]
    let m = input[1]
    let total = n + m

    let combinations = Array<Int64>(m + 1, { _ => 0 })
    combinations[0] = 1
    var core: Int64 = 1
    var exponentOfThree: Int64 = 0
    var r: Int64 = 1
    while (r <= m) {
        var numerator = total - r + 1
        var denominator = r
        while (numerator % 3 == 0) {
            numerator /= 3
            exponentOfThree += 1
        }
        while (denominator % 3 == 0) {
            denominator /= 3
            exponentOfThree -= 1
        }
        core = core * numerator % MOD
        core = core * inverse(denominator) % MOD
        combinations[r] = core * power(3, exponentOfThree) % MOD
        r += 1
    }

    var factorials: Int64 = 1
    var i: Int64 = 2
    while (i <= n) {
        factorials = factorials * i % MOD
        i += 1
    }
    i = 2
    while (i <= m) {
        factorials = factorials * i % MOD
        i += 1
    }

    var minimumDamage: Int64 = 0
    if (m > n) {
        minimumDamage = m - n
    }
    var damage: Int64 = 0
    while (damage <= m) {
        var answer: Int64 = 0
        if (damage >= minimumDamage) {
            let chosen = m - damage
            var typeOrders = combinations[chosen]
            if (chosen > 0) {
                typeOrders = (typeOrders - combinations[chosen - 1] + MOD) % MOD
            }
            answer = typeOrders * factorials % MOD
        }
        println(answer)
        damage += 1
    }
}
