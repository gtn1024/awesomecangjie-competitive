import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let head = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = head[0]
    let m = head[1]
    let s = reader.readln().getOrThrow().trimAscii().toArray()
    let t = reader.readln().getOrThrow().trimAscii().toArray()
    var ans: Int64 = 0
    let suff = Array<Int64>(n + 2, { _ => 0 })
    var delta = -m + 1
    while (delta < n) {
        var lo = delta
        if (lo < 0) {
            lo = 0
        }
        var hi = m - 1 + delta
        if (hi > n - 1) {
            hi = n - 1
        }
        if (lo <= hi) {
            suff[hi + 1] = 0
            var runR: Int64 = 0
            var x = hi
            while (x >= lo) {
                let cs = s[x]
                let ct = t[x - delta]
                if (cs == ct) {
                    runR += 1
                    suff[x] = suff[x + 1]
                } else {
                    if (cs > ct) {
                        suff[x] = suff[x + 1] + runR + 1
                    } else {
                        suff[x] = suff[x + 1]
                    }
                    runR = 0
                }
                x -= 1
            }
            var runL: Int64 = 0
            x = lo
            while (x <= hi) {
                let cs = s[x]
                let ct = t[x - delta]
                if (cs == ct) {
                    runL += 1
                } else {
                    if (cs < ct) {
                        ans += (runL + 1) * suff[x + 1]
                    }
                    runL = 0
                }
                x += 1
            }
        }
        delta += 1
    }
    println(ans)
}
