import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let hw = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let h = hw[0]
    let w = hw[1]
    let cnt = Array<Int64>(w, { _ => 0 })
    var r: Int64 = 0
    while (r < h) {
        let s = reader.readln().getOrThrow()
        var j: Int64 = 0
        while (j < w) {
            if (Int64(s[j]) == 49) {
                cnt[j] += 1
            }
            j += 1
        }
        r += 1
    }
    let pw = Array<Int64>(w, { _ => 0 })
    var k: Int64 = 0
    while (k < w) {
        pw[k] = 1 << (w - 1 - k)
        k += 1
    }
    var base: Int64 = 0
    k = 0
    while (k < w) {
        base += cnt[k] * pw[k]
        k += 1
    }
    var best: Int64 = -(1 << 62)
    var i: Int64 = 0
    while (i < w) {
        var j: Int64 = i + 1
        while (j < w) {
            let delta = (pw[i] - pw[j]) * (cnt[j] - cnt[i])
            if (delta > best) {
                best = delta
            }
            j += 1
        }
        i += 1
    }
    println(base + best)
}
