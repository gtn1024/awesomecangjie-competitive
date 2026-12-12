import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow()
    let t = reader.readln().getOrThrow()
    var a: Int64 = 0
    var b: Int64 = 0
    for (i in 0..n) {
        let sc = Int64(s[i])
        let tc = Int64(t[i])
        if (sc == 49 && tc == 48) {
            a += 1
        }
        if (sc == 48 && tc == 49) {
            b += 1
        }
    }
    if (a > b) {
        println(a)
    } else {
        println(b)
    }
}
