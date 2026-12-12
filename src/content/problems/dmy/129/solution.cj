import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        let s = reader.readln().getOrThrow()
        var ca: Int64 = 0
        var cb: Int64 = 0
        for (ch in s.toRuneArray()) {
            if (ch == r'A') {
                ca += 1
            } else {
                cb += 1
            }
        }
        if (ca > cb) {
            println("A")
        } else {
            println("B")
        }
    }
}
