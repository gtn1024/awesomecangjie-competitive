import std.console.*
import std.convert.*

main() {
    let reader = Console.stdIn
    let n = Int64.parse(reader.readln().getOrThrow())
    let mod: Int64 = 1000000007

    var answer: Int64 = 0
    var highestBit: Int64 = 1
    while (highestBit * 2 <= n) {
        answer = (answer + highestBit % mod * ((highestBit - 1) % mod) % mod) % mod
        highestBit *= 2
    }

    let remainder = n - highestBit
    answer = (answer + remainder % mod * ((remainder + 1) % mod) % mod) % mod
    println(answer)
}
