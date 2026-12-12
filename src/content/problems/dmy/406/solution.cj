import std.convert.*
import std.env.*
import std.sort.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let d = Array<Int64>(n + 1, { _ => 0 })
    let c = Array<Int64>(n + 1, { _ => 0 })
    var maxd: Int64 = 0
    for (i in 1..=n) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        d[i] = line[0]
        c[i] = line[1]
        if (line[0] > maxd) {
            maxd = line[0]
        }
    }
    // 按深度排序，深度相同按编号排序
    let order = Array<Int64>(n, { i => Int64(i + 1) })
    sort(order, by: { a: Int64, b: Int64 =>
        if (d[a] != d[b]) {
            if (d[a] < d[b]) { Ordering.LT } else { Ordering.GT }
        } else {
            if (a < b) { Ordering.LT } else { Ordering.GT }
        }
    })
    // seg[k] 为深度 k 的点在 order 中的起始下标，seg[maxd + 1] = n
    let seg = Array<Int64>(maxd + 2, { _ => 0 })
    var idx: Int64 = 0
    for (k in 0..=maxd) {
        seg[k] = idx
        while (idx < n && d[order[idx]] == k) {
            idx += 1
        }
    }
    seg[maxd + 1] = n
    let p = Array<Int64>(n + 1, { _ => 0 })
    let used = Array<Int64>(n + 1, { _ => 0 })
    // 深度 0 的点为根，父亲记为 0
    for (j in seg[0]..seg[1]) {
        p[order[j]] = 0
    }
    // 逐层处理：每个点选上一层中编号最小且儿子未满的点做父亲
    for (k in 1..=maxd) {
        var fp = seg[k - 1]
        for (j in seg[k]..seg[k + 1]) {
            let cur = order[j]
            while (used[order[fp]] >= c[order[fp]]) {
                fp += 1
            }
            p[cur] = order[fp]
            used[order[fp]] += 1
        }
    }
    for (i in 1..=n) {
        if (i > 1) {
            print(" ")
        }
        print(p[i])
    }
    println()
}
