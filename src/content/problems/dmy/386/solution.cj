import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow()
    let t = reader.readln().getOrThrow()
    var ok = true
    for (i in 0..n) {
        if (s[i] != t[i] && s[i] != UInt8(0x3F) && t[i] != UInt8(0x3F)) {
            ok = false
            break
        }
    }
    println(if (ok) { "Yes" } else { "No" })
}
