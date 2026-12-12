import std.console.*
import std.convert.*

let MOD: Int64 = 666666666
let BIG_MOD: Int64 = MOD * 9

func mulMod(a: Int64, b: Int64, mod: Int64): Int64 {
    var x = a % mod
    var y = b
    var result: Int64 = 0
    while (y > 0) {
        if (y % 2 == 1) {
            result = (result + x) % mod
        }
        x = (x + x) % mod
        y = y / 2
    }
    return result
}

func powMod(base: Int64, exp: Int64, mod: Int64): Int64 {
    var b = base % mod
    var e = exp
    var result: Int64 = 1
    while (e > 0) {
        if (e % 2 == 1) {
            result = mulMod(result, b, mod)
        }
        b = mulMod(b, b, mod)
        e = e / 2
    }
    return result
}

func countRay(length: Int64): Int64 {
    let numerator = (powMod(4, length + 1, BIG_MOD) + (6 * length + 5) % BIG_MOD) % BIG_MOD
    return numerator / 9
}

main() {
    let reader = Console.stdIn
    let input = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = input[0]
    let x = input[1]
    let y = input[2]

    var vertical: Int64 = 0
    if (x > 1) {
        vertical += 1
    }
    if (x < n) {
        vertical += 1
    }
    var horizontal: Int64 = 0
    if (y > 1) {
        horizontal += 1
    }
    if (y < n) {
        horizontal += 1
    }
    let diagonal = vertical * horizontal

    var invalid = powMod(4, (n - 1) * (n - 1) - diagonal, MOD)
    invalid = mulMod(invalid, powMod(3, diagonal, MOD), MOD)
    invalid = mulMod(invalid, countRay(x - 1), MOD)
    invalid = mulMod(invalid, countRay(n - x), MOD)
    invalid = mulMod(invalid, countRay(y - 1), MOD)
    invalid = mulMod(invalid, countRay(n - y), MOD)

    let total = powMod(4, n * n, MOD)
    let answer = (total - invalid + MOD) % MOD
    println(answer)
}
