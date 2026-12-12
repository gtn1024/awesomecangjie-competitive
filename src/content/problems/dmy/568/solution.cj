import std.env.*
import std.convert.*

func solve(reader: ConsoleReader) {
    let INF: Int64 = 4000000000000000000
    let head = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = head[0]
    let m = head[1]
    let x = head[2]
    let y = head[3]
    let z = head[4]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    // prev[j]：已配好前 i 个 b，当前副本处理完前 j 个元素的最小费用
    var prev = Array<Int64>(n + 1, { k: Int64 => x + k * z })
    var cur = Array<Int64>(n + 1, { _ => 0 })
    for (i in 0..m) {
        let bi = b[i]
        // 先在 cur 里算出「本层不新粘贴」的代价 A[j]
        var last: Int64 = INF
        cur[0] = INF
        for (j in 1..=n) {
            let d = a[j - 1] - bi
            let diff = if (d >= 0) { d } else { -d }
            let matched = prev[j - 1] + y * diff
            let deleted = last + z
            let now = if (matched < deleted) { matched } else { deleted }
            cur[j] = now
            last = now
        }
        // 本层新粘贴一份：先删掉当前副本剩下的元素，再付粘贴费
        var best: Int64 = INF
        for (j in 1..=n) {
            let cand = cur[j] + (n - j) * z
            if (cand < best) {
                best = cand
            }
        }
        let start = x + best
        cur[0] = start
        for (j in 1..=n) {
            let straight = start + j * z
            if (straight < cur[j]) {
                cur[j] = straight
            }
        }
        let tmp = prev
        prev = cur
        cur = tmp
    }

    var ans: Int64 = INF
    for (j in 0..=n) {
        let cand = prev[j] + (n - j) * z
        if (cand < ans) {
            ans = cand
        }
    }
    println(ans)
}

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        solve(reader)
    }
}
