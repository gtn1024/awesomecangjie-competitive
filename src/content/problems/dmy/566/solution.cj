import std.env.*
import std.convert.*

func larger(x: Int64, y: Int64): Int64 {
    if (x > y) {
        return x
    }
    return y
}

func smaller(x: Int64, y: Int64): Int64 {
    if (x < y) {
        return x
    }
    return y
}

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let raw = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let a = Array<Int64>(n + 2, { _ => 0 })
    for (i in 1..=n) {
        a[i] = raw[i - 1]
    }
    let K = (n + 1) / 2
    let INF: Int64 = 1 << 60
    // 行 p 的两种状态：第 p 座建房 / 不建房，j 为已建房数量
    var d0 = Array<Int64>(K + 1, { _ => INF })
    var d1 = Array<Int64>(K + 1, { _ => INF })
    var e0 = Array<Int64>(K + 1, { _ => INF })
    var e1 = Array<Int64>(K + 1, { _ => INF })
    d0[0] = 0
    for (p in 1..=n) {
        let c0 = Array<Int64>(K + 1, { _ => INF })
        let c1 = Array<Int64>(K + 1, { _ => INF })
        for (j in 0..=K) {
            c0[j] = smaller(d0[j], d1[j])
        }
        // 建房 p 时右邻 p+1 的降低量（p 为末座时不计）
        let right = if (p + 1 <= n) { larger(0, a[p + 1] - a[p] + 1) } else { 0 }
        if (p == 1) {
            c1[1] = right
        } else {
            let left0 = larger(0, a[p - 1] - a[p] + 1)
            let left1 = if (p >= 3) { larger(0, smaller(a[p - 1], a[p - 2] - 1) - a[p] + 1) } else { 0 }
            for (j in 1..=K) {
                var best = e0[j - 1] + left0
                if (p >= 3) {
                    let w = e1[j - 1] + left1
                    if (w < best) {
                        best = w
                    }
                }
                c1[j] = best + right
            }
        }
        e0 = d0
        e1 = d1
        d0 = c0
        d1 = c1
    }
    let ans = Array<Int64>(K + 1, { _ => INF })
    var best: Int64 = INF
    var k = K
    while (k >= 1) {
        let v = smaller(d0[k], d1[k])
        if (v < best) {
            best = v
        }
        ans[k] = best
        k -= 1
    }
    let sb = StringBuilder()
    for (i in 1..=K) {
        if (i > 1) {
            sb.append(" ")
        }
        sb.append(ans[i])
    }
    println(sb.toString())
}
