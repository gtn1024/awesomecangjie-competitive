import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let q = first[1]
    let w = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    let pre = Array<Int64>(n, { _ => 0 })
    var s: Int64 = 0
    for (i in 0..(n - 1)) {
        s += w[i]
        pre[i + 1] = s
    }

    let diff = Array<Int64>(n + 1, { _ => 0 })
    var total: Int64 = 0
    for (_ in 0..q) {
        let lr = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let l = lr[0]
        let r = lr[1]
        total += pre[r - 1] - pre[l - 1]
        diff[l] += 1
        diff[r] -= 1
    }

    var best: Int64 = 0
    var cur: Int64 = 0
    for (i in 1..n) {
        cur += diff[i]
        let gain = w[i - 1] * cur
        if (gain > best) {
            best = gain
        }
    }
    println(total - best)
}
