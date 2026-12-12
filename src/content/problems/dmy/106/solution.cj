import std.convert.*
import std.env.*
import std.sort.*

main() {
    let reader = getStdIn()
    let firstLine = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let n = Int64.parse(firstLine[0])
    let q = Int64.parse(firstLine[1])
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ s: String => Int64.parse(s) })
    // 把原下标按 a 值升序排序，构建值序双向链表
    let order = Array<Int64>(n, { k: Int64 => k })
    sort(order, key: { k: Int64 => a[k] })
    let vs = Array<Int64>(n, { k: Int64 => a[order[k]] })
    let pos = Array<Int64>(n, { _ => 0 })
    for (k in 0..n) {
        pos[order[k]] = k
    }
    let prev = Array<Int64>(n, { _ => 0 })
    let next = Array<Int64>(n, { _ => 0 })
    for (k in 0..n) {
        prev[k] = k - 1
        next[k] = k + 1
    }
    next[n - 1] = -1
    prev[0] = -1
    // mind[i] = min_{j<i} |a_j - a_i|；mind[0] = a[0] 表示恒直接做
    let mind = Array<Int64>(n, { _ => 0 })
    var ii = n - 1
    while (ii >= 0) {
        let p = pos[ii]
        let ai = a[ii]
        if (ii == 0) {
            mind[ii] = ai
        } else {
            // 当前存活集合 = {a_0..a_i}，前驱后继必在 {a_0..a_{i-1}} 中
            var best = Int64(2000000005)
            let pr = prev[p]
            if (pr >= 0) {
                let d = ai - vs[pr]
                if (d < best) {
                    best = d
                }
            }
            let nx = next[p]
            if (nx >= 0) {
                let d = vs[nx] - ai
                if (d < best) {
                    best = d
                }
            }
            mind[ii] = best
        }
        // 从链表删除位置 p
        let pr = prev[p]
        let nx = next[p]
        if (pr >= 0) {
            next[pr] = nx
        }
        if (nx >= 0) {
            prev[nx] = pr
        }
        ii -= 1
    }
    // 离线回答询问：save[i] = min(a[i], mind[i])
    var SA = Int64(0)
    for (k in 0..n) {
        SA += a[k]
    }
    let save = Array<Int64>(n, { k: Int64 => if (a[k] < mind[k]) { a[k] } else { mind[k] } })
    let idx = Array<Int64>(n, { k: Int64 => k })
    sort(idx, key: { k: Int64 => mind[k] })
    let sm = Array<Int64>(n, { _ => 0 })
    let psave = Array<Int64>(n, { _ => 0 })
    let pa = Array<Int64>(n, { _ => 0 })
    for (k in 0..n) {
        let oi = idx[k]
        sm[k] = mind[oi]
        psave[k] = save[oi]
        pa[k] = a[oi]
    }
    let pSave = Array<Int64>(n + 1, { _ => 0 })
    let pA = Array<Int64>(n + 1, { _ => 0 })
    for (k in 0..n) {
        pSave[k + 1] = pSave[k] + psave[k]
        pA[k + 1] = pA[k] + pa[k]
    }
    var qi = Int64(0)
    while (qi < q) {
        let x = Int64.parse(reader.readln().getOrThrow())
        // 二分找 mind <= x 的元素个数（上界）
        var lo = Int64(0)
        var hi = n
        while (lo < hi) {
            let mid = (lo + hi) >> 1
            if (sm[mid] <= x) {
                lo = mid + 1
            } else {
                hi = mid
            }
        }
        let cnt = lo
        let ans = pSave[cnt] + (SA - pA[cnt])
        println(ans)
        qi += 1
    }
}
