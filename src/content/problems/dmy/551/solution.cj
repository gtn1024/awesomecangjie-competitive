import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let W = first[0]
    let n = first[1]
    let NEG: Int64 = -4611686018427387904
    var dp = Array<Int64>(W + 1, { _ => NEG })
    dp[0] = 0
    let old = Array<Int64>(W + 1, { _ => NEG })
    let q = Array<Int64>(W + 2, { _ => 0 })
    for (_ in 0..n) {
        let t = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let L = t[0]
        let R = t[1]
        let V = t[2]
        for (j in 0..=W) {
            old[j] = dp[j]
        }
        var head = 0
        var tail = 0
        var w = L
        while (w <= W) {
            let add = w - L
            if (old[add] > NEG) {
                let vv = old[add]
                while (tail > head && old[q[tail - 1]] <= vv) {
                    tail -= 1
                }
                q[tail] = add
                tail += 1
            }
            let lo = w - R
            while (tail > head && q[head] < lo) {
                head += 1
            }
            if (tail > head) {
                let cand = old[q[head]] + V
                if (cand > dp[w]) {
                    dp[w] = cand
                }
            }
            w += 1
        }
    }
    if (dp[W] > 0) {
        println(dp[W])
    } else {
        println(-1)
    }
}
