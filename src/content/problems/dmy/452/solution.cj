import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let nm = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let m = nm[1]
    var l = nm[2]
    var r = nm[2]
    var cnt: Int64 = 0
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    for (x in a) {
        if (x >= l && x <= r) {
            cnt += 1
            if (l > 1) {
                l -= 1
            }
            if (r < m) {
                r += 1
            }
        } else if (x < l) {
            l -= 1
            r -= 1
        } else {
            l += 1
            r += 1
        }
    }
    println("${cnt} ${l} ${r}")
}
