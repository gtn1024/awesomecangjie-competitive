import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow()
    var maxrun: Int64 = 1
    var cur: Int64 = 1
    var allzero = true
    if (s[0] == 49) {
        allzero = false
    }
    var i: Int64 = 1
    while (i < n) {
        if (s[i] == 49) {
            allzero = false
        }
        if (s[i] == s[i - 1]) {
            cur += 1
            if (cur > maxrun) {
                maxrun = cur
            }
        } else {
            cur = 1
        }
        i += 1
    }
    if (allzero) {
        println(0)
    } else {
        println(n - maxrun + 1)
    }
}
