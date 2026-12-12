import std.convert.*
import std.env.*

func isGood(x: Int64): Bool {
    var v = x
    while (v > 0) {
        if (v % 10 % 3 != 0) {
            return false
        }
        v /= 10
    }
    return true
}

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    var ans = 0
    for (i in 1..=n) {
        if (isGood(i)) {
            ans++
        }
    }
    println(ans)
}
