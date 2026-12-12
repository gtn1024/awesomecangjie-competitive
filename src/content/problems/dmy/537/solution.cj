import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let raw = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let blk = Array<Int64>(n, { _ => 0 })
    var m: Int64 = 0
    for (i in 0..n) {
        if (m == 0 || blk[m - 1] != raw[i]) {
            blk[m] = raw[i]
            m += 1
        }
    }
    if (m == 1) {
        println(0)
    } else {
        var prev1 = Array<Int64>(m, { _ => 0 })
        var prev2 = Array<Int64>(m, { _ => 0 })
        var cur = Array<Int64>(m, { _ => 0 })
        for (len in 2..=m) {
            for (l in 0..=(m - len)) {
                var best = prev1[l]
                if (prev1[l + 1] < best) {
                    best = prev1[l + 1]
                }
                best += 1
                if (blk[l] == blk[l + len - 1]) {
                    let v = prev2[l + 1] + 1
                    if (v < best) {
                        best = v
                    }
                }
                cur[l] = best
            }
            let tmp = prev2
            prev2 = prev1
            prev1 = cur
            cur = tmp
        }
        println(prev1[0])
    }
}
