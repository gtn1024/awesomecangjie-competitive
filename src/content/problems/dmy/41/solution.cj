import std.convert.*
import std.env.*
import std.sort.*

func finalPos(p: Int64, d: Int64, t: Int64, L: Int64, R: Int64): Int64 {
    if (L == -1 && R == -1) {
        return p + d * t
    }
    if (L == -1) {
        if (d == 1) {
            let c = R - p
            if (t < c) {
                return p + t
            }
            return R - (t - c)
        }
        return p - t
    }
    if (R == -1) {
        if (d == -1) {
            let c = p - L
            if (t < c) {
                return p - t
            }
            return L + (t - c)
        }
        return p + t
    }
    let P = 2 * (R - L)
    if (d == 1) {
        let c = R - p
        if (t < c) {
            return p + t
        }
        let t2 = (t - c) % P
        if (t2 <= R - L) {
            return R - t2
        }
        return L + (t2 - (R - L))
    }
    let c = p - L
    if (t < c) {
        return p - t
    }
    let t2 = (t - c) % P
    if (t2 <= R - L) {
        return L + t2
    }
    R - (t2 - (R - L))
}

main() {
    let reader = getStdIn()
    let l1 = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let n = l1[0]
    let m = l1[1]
    let t = l1[2]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let d = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let walls = if (m > 0) {
        reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    } else {
        Array<Int64>(0, { _ => 0 })
    }
    sort(walls)
    let order = Array<Int64>(n, { i => i })
    sort(order, key: { i => a[i] })
    let rank = Array<Int64>(n, { _ => 0 })
    for (j in 0..n) {
        rank[order[j]] = j
    }
    let pos = Array<Int64>(n, { _ => 0 })
    var li: Int64 = -1
    var ri: Int64 = 0
    for (j in 0..n) {
        let id = order[j]
        let p = a[id]
        while (ri < m && walls[ri] < p) {
            li = ri
            ri += 1
        }
        let L = if (li >= 0) { walls[li] } else { -1 }
        let R = if (ri < m) { walls[ri] } else { -1 }
        pos[j] = finalPos(p, d[id], t, L, R)
    }
    sort(pos)
    for (i in 0..n) {
        if (i > 0) {
            print(" ")
        }
        print(pos[rank[i]])
    }
    println()
}
