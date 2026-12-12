import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let m = Int64.parse(first[1])
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    var lines = Int64(1)
    var cur = Int64(0)
    for (i in 0..Int64(a.size)) {
        let len = a[i]
        if (cur == 0) {
            cur = len
        } else if (cur + 1 + len <= m) {
            cur += 1 + len
        } else {
            lines += 1
            cur = len
        }
    }
    println(lines)
}
