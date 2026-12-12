import std.console.*
import std.convert.*

main() {
    let reader = Console.stdIn
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow()
    var max = 0
    var cur = 0
    for (ch in s.runes()) {
        if (ch == r'W') {
            cur += 1
            if (cur > max) {
                max = cur
            }
        } else {
            cur = 0
        }
    }
    println("${max}")
}
