import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let m = 2 * n - 1
    let s = Array<Rune>(n, { _ => r' ' })
    var ok = true
    for (r in 0..m) {
        let line = reader.readln().getOrThrow()
        let runes = line.toRuneArray()
        for (c in 0..m) {
            var d = r
            if (c < d) { d = c }
            if (m - 1 - r < d) { d = m - 1 - r }
            if (m - 1 - c < d) { d = m - 1 - c }
            let ch = runes[Int64(c)]
            if (s[Int64(d)] == r' ') {
                s[Int64(d)] = ch
            } else if (s[Int64(d)] != ch) {
                ok = false
            }
        }
    }
    if (!ok) {
        println("No")
    } else {
        println("Yes")
        for (ch in s) {
            print(ch)
        }
        println()
    }
}
