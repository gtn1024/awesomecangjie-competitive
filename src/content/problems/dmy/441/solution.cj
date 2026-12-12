import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var base: Int64 = 0
    var i: Int64 = 0
    while (i + 1 < n) {
        if (a[i] == a[i + 1]) {
            base += 1
        }
        i += 1
    }
    var maxL: Int64 = 0
    var best: Int64 = -2
    i = 0
    while (i < n) {
        if (i >= 1) {
            var li: Int64 = 0
            if (a[i - 1] == a[i] + 1) {
                li = 1
            }
            if (a[i - 1] == a[i]) {
                li -= 1
            }
            if (li > maxL) {
                maxL = li
            }
        }
        var ri: Int64 = 0
        if (i + 1 < n) {
            if (a[i] == a[i + 1] - 1) {
                ri = 1
            }
            if (a[i] == a[i + 1]) {
                ri -= 1
            }
        }
        let cur = maxL + ri
        if (cur > best) {
            best = cur
        }
        i += 1
    }
    println(base + best)
}
