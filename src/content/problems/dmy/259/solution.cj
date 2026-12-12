import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let head = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = head[0]
    let q = head[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    let INF: Int64 = 4000000005
    var qi: Int64 = 0
    while (qi < q) {
        let w = Int64.parse(reader.readln().getOrThrow())
        var ans: Int64 = -1

        // 候选 A：取最小的满足 val_d >= w 的 a_d
        var lo: Int64 = 0
        var hi: Int64 = n - 1
        var f: Int64 = -1
        while (lo <= hi) {
            let mid = (lo + hi) / 2
            if (a[mid] + b[mid] >= w) {
                f = mid
                hi = mid - 1
            } else {
                lo = mid + 1
            }
        }
        if (f != -1) {
            ans = a[f]
        }

        // 候选 B：val_d < w < gap_d 时支付 w - b_d
        lo = 0
        hi = n - 1
        var p: Int64 = -1
        while (lo <= hi) {
            let mid = (lo + hi) / 2
            if (a[mid] + b[mid] < w) {
                p = mid
                lo = mid + 1
            } else {
                hi = mid - 1
            }
        }
        if (p != -1) {
            var gapv: Int64 = INF
            if (p < n - 1) {
                gapv = a[p + 1] + b[p]
            }
            if (w < gapv) {
                let cand = w - b[p]
                if (ans == -1 || cand < ans) {
                    ans = cand
                }
            }
        }

        println(ans)
        qi += 1
    }
}
