import std.env.*
import std.convert.*

main() {
    let n = Int64.parse(getStdIn().readln().getOrThrow())
    var buf = Array<Int64>(20, { _ => 0 })
    var len: Int64 = 0
    var t = n
    while (t > 0) {
        buf[len] = t % 10
        t /= 10
        len += 1
    }
    let L = len
    let d = Array<Int64>(L, { _ => 0 })
    for (i in 0..L) {
        d[i] = buf[L - 1 - i]
    }

    var ans: Int64 = 0
    for (s in 1..=(9 * L)) {
        let sz = (s + 1) * s
        var cur = Array<Int64>(sz, { _ => 0 })
        var nxt = Array<Int64>(sz, { _ => 0 })
        var tsum: Int64 = 0
        var trem: Int64 = 0
        var alive = true
        for (i in 0..L) {
            for (j in 0..sz) {
                nxt[j] = 0
            }
            let curDigit = d[i]
            let cap = if (9 * i < s) { 9 * i } else { s }
            for (sum in 0..=cap) {
                let base = sum * s
                let lim = if (s - sum < 9) { s - sum } else { 9 }
                for (r in 0..s) {
                    let v = cur[base + r]
                    if (v == 0) {
                        continue
                    }
                    let nr = (r * 10) % s
                    for (c in 0..=lim) {
                        nxt[(sum + c) * s + (nr + c) % s] += v
                    }
                }
            }
            if (alive) {
                if (curDigit > 0) {
                    let rest = s - tsum
                    let cend = if (curDigit - 1 < rest) { curDigit - 1 } else { rest }
                    let base = tsum * s
                    let nr = (trem * 10) % s
                    for (c in 0..=cend) {
                        nxt[base + c * s + (nr + c) % s] += 1
                    }
                }
                tsum += curDigit
                trem = (trem * 10 + curDigit) % s
                if (tsum > s) {
                    alive = false
                }
            }
            let tmp = cur
            cur = nxt
            nxt = tmp
        }
        ans += cur[s * s]
        if (alive && tsum == s && trem == 0) {
            ans += 1
        }
    }
    println(ans)
}
