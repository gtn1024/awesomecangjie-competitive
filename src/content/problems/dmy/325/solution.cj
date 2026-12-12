import std.console.*
import std.convert.*

main() {
    let reader = Console.stdIn
    let input = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = input[0]
    let k = input[1]
    let s = reader.readln().getOrThrow().toRuneArray()

    var left: Int64 = 0
    var equalPairs: Int64 = 0
    var answer: Int64 = 1
    for (right in 1..n) {
        if (s[right] == s[right - 1]) {
            equalPairs++
        }
        while (equalPairs > 2 * k) {
            if (s[left] == s[left + 1]) {
                equalPairs--
            }
            left++
        }
        answer = max(answer, right - left + 1)
    }

    println(answer)
}
