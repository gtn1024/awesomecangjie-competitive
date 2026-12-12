import std.env.*
import std.convert.*
import std.sort.*

func solve(reader: ConsoleReader) {
    reader.readln().getOrThrow()
    let c = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    sort(c)
    var s: Int64 = 0
    var ok = true
    for (v in c) {
        if (v == 1) {
            s += 1
        } else if (v <= s) {
            s += v
        } else {
            ok = false
            break
        }
    }
    println(if (ok) { "YES" } else { "NO" })
}

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        solve(reader)
    }
}
