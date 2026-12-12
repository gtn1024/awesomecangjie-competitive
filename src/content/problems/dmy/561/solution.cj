import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        let head = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let n = head[0]
        let k = head[1]
        let z = head[2]
        let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

        let pre = Array<Int64>(n, { _ => 0 })
        pre[0] = a[0]
        for (i in 1..n) {
            pre[i] = pre[i - 1] + a[i]
        }

        // best[i] = max(a[p] + a[p + 1]) over 0 <= p <= i - 1
        let best = Array<Int64>(n, { _ => -1 })
        for (i in 1..n) {
            let cand = a[i - 1] + a[i]
            best[i] = if (i >= 2 && best[i - 1] > cand) { best[i - 1] } else { cand }
        }

        var ans: Int64 = -1
        var j: Int64 = 0
        while (j <= z && 2 * j <= k) {
            let f = k - 2 * j
            // 最后一步向右：最远到 f，做 j 次「左-右」循环
            if (j == 0 || f >= 1) {
                var val = pre[f]
                if (j > 0) {
                    val += j * best[f]
                }
                if (val > ans) {
                    ans = val
                }
            }
            // 最后一步向左：最远到 f + 1，做 j - 1 次循环，最后左到 f
            let pp = f + 1
            if (j >= 1 && pp <= n - 1) {
                var val = pre[pp] + a[pp - 1]
                if (j >= 2) {
                    val += (j - 1) * best[pp]
                }
                if (val > ans) {
                    ans = val
                }
            }
            j += 1
        }
        println(ans)
    }
}
