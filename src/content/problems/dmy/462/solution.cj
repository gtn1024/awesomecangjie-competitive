import std.env.*
import std.convert.*

func mnOf(a: Int64, b: Int64): Int64 {
    if (a < b) {
        return a
    }
    return b
}

class SegTree {
    var mn: Array<Int64>
    var lz: Array<Int64>

    init(leaves: Int64) {
        mn = Array<Int64>(4 * leaves + 8, { _ => 0 })
        lz = Array<Int64>(4 * leaves + 8, { _ => 0 })
    }

    func build(node: Int64, l: Int64, r: Int64): Unit {
        if (l == r) {
            mn[node] = -l
            return
        }
        let mid = (l + r) / 2
        build(2 * node, l, mid)
        build(2 * node + 1, mid + 1, r)
        mn[node] = mnOf(mn[2 * node], mn[2 * node + 1])
    }

    func push(node: Int64): Unit {
        let d = lz[node]
        if (d != 0) {
            mn[2 * node] += d
            lz[2 * node] += d
            mn[2 * node + 1] += d
            lz[2 * node + 1] += d
            lz[node] = 0
        }
    }

    func update(node: Int64, l: Int64, r: Int64, ql: Int64, qr: Int64, v: Int64): Unit {
        if (qr < l || r < ql) {
            return
        }
        if (ql <= l && r <= qr) {
            mn[node] += v
            lz[node] += v
            return
        }
        push(node)
        let mid = (l + r) / 2
        update(2 * node, l, mid, ql, qr, v)
        update(2 * node + 1, mid + 1, r, ql, qr, v)
        mn[node] = mnOf(mn[2 * node], mn[2 * node + 1])
    }

    func query(node: Int64, l: Int64, r: Int64, ql: Int64, qr: Int64): Int64 {
        if (qr < l || r < ql) {
            return 1000000000000
        }
        if (ql <= l && r <= qr) {
            return mn[node]
        }
        push(node)
        let mid = (l + r) / 2
        return mnOf(query(2 * node, l, mid, ql, qr), query(2 * node + 1, mid + 1, r, ql, qr))
    }

    // 返回 [0, bound] 中值 <= v 的最右下标，不存在返回 -1
    func findRight(node: Int64, l: Int64, r: Int64, bound: Int64, v: Int64): Int64 {
        if (l > bound) {
            return -1
        }
        if (mn[node] > v) {
            return -1
        }
        if (l == r) {
            return l
        }
        push(node)
        let mid = (l + r) / 2
        var res = findRight(2 * node + 1, mid + 1, r, bound, v)
        if (res < 0) {
            res = findRight(2 * node, l, mid, bound, v)
        }
        return res
    }
}

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let p = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ x: String => Int64.parse(x) })

    // pos[v] = 值 v 所在的位置（1..n）
    let pos = Array<Int64>(n + 1, { _ => 0 })
    for (i in 0..n) {
        pos[p[i]] = i + 1
    }

    // A[x] = 2 * #{l <= x : p_l <= t} - x，这里用叶子 0..n 的线段树维护
    let seg = SegTree(n + 1)
    seg.build(1, 0, n)

    // Q[j] = 使后缀 [j, n] 满足「每个前缀的小值不少于大值」的最小阈值 t
    let Q = Array<Int64>(n + 2, { _ => 0 })
    for (t in 1..=n) {
        let q = pos[t]
        seg.update(1, 0, n, q, n, 2)
        let u = seg.query(1, 0, n, q, n)
        let low = u - 1
        var hi = q - 1
        var v = u
        while (hi >= 0) {
            let i = seg.findRight(1, 0, n, hi, v)
            if (i < 0) {
                break
            }
            let ai = seg.query(1, 0, n, i, i)
            if (ai < low) {
                break
            }
            if (Q[i + 1] == 0) {
                Q[i + 1] = t
            }
            hi = i - 1
            v = ai
        }
    }
    for (j in 1..=n) {
        if (Q[j] == 0) {
            Q[j] = n
        }
    }

    // 位置 i 的元素从阈值 max(p_i, Q[i+1]) 起保留
    let bucket = Array<Int64>(n + 2, { _ => 0 })
    for (i in 1..=n) {
        var L = Q[i + 1]
        if (p[i - 1] > L) {
            L = p[i - 1]
        }
        bucket[L] += p[i - 1]
    }

    var acc: Int64 = 0
    for (t in 1..=n) {
        acc += bucket[t]
        println(acc)
    }
}
