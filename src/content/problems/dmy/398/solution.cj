import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    var a = Array<Int64>(n * n, { _ => 0 })
    for (i in 0..n) {
        let row = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
        for (j in 0..n) {
            a[i * n + j] = row[j]
        }
    }
    var ans: Int64 = 0
    for (i in 0..n) {
        let s = reader.readln().getOrThrow()
        for (j in 0..n) {
            if (s[j] == UInt8(0x58)) {
                ans = ans + a[i * n + j]
            }
        }
    }
    println(ans)
}
