import std.env.*
import std.convert.*

main() {
    let first = getStdIn().readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let k = first[1]
    let x = first[2]
    let a = getStdIn().readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let NEG: Int64 = -1152921504606846976
    var prev = Array<Int64>(n, { _ => NEG })
    for (i in 0..n) {
        if (i + 1 <= k) {
            prev[i] = a[i]
        }
    }
    let dq = Array<Int64>(n + 1, { _ => 0 })
    var j: Int64 = 2
    while (j <= x) {
        let cur = Array<Int64>(n, { _ => NEG })
        var h: Int64 = 0
        var t: Int64 = 0
        for (c in 0..n) {
            if (c >= 1) {
                let idx = c - 1
                while (t > h && prev[dq[t - 1]] <= prev[idx]) {
                    t -= 1
                }
                dq[t] = idx
                t += 1
            }
            while (t > h && dq[h] < c - k) {
                h += 1
            }
            if (t > h && prev[dq[h]] > NEG / 2) {
                cur[c] = prev[dq[h]] + a[c]
            }
        }
        prev = cur
        j += 1
    }
    var ans = NEG
    for (c in (n - k)..n) {
        if (prev[c] > ans) {
            ans = prev[c]
        }
    }
    if (ans < 0) {
        println(-1)
    } else {
        println(ans)
    }
}
