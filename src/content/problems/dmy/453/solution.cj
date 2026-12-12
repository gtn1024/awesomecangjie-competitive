import std.convert.*
import std.collection.*
import std.env.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({
        p: String => Int64.parse(p)
    })
    let n = first[0]
    let k = first[1]
    let s = first[2]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({
        p: String => Int64.parse(p)
    })
    let t0: Int64
    if (k <= n) {
        // k 小（k <= n <= 2e5），每种颜色都能枚举
        let cnt = Array<Int64>(k, { _ => 0 })
        for (x in a) {
            cnt[x - 1] = cnt[x - 1] + 1
        }
        let s0 = s - 1
        var best: Int64 = 1000000000000000000
        for (c in 0..k) {
            let offset = (c - s0 + k) % k
            // 颜色 c 的第 cnt[c]+1 次出现位置，第一次越界即失败
            let bad = offset + cnt[c] * k
            if (bad < best) {
                best = bad
            }
        }
        t0 = best
    } else {
        // k > n 时必有未出现的颜色，答案取决于从 s 向后第一个未出现颜色
        let seen = HashSet<Int64>()
        for (x in a) {
            seen.add(x - 1)
        }
        let s0 = s - 1
        var d: Int64 = 0
        while (seen.contains((s0 + d) % k)) {
            d = d + 1
        }
        t0 = d
    }
    let ans = if (t0 < n) { t0 } else { n }
    println(ans)
}
