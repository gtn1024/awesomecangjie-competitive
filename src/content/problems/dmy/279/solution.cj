import std.convert.*
import std.env.*

func mymin(a: Int64, b: Int64): Int64 {
    if (a < b) { a } else { b }
}

func mymax(a: Int64, b: Int64): Int64 {
    if (a > b) { a } else { b }
}

// 对 0 索引数组 v 建稀疏表（区间最小值）
func buildST(v: Array<Int64>, n: Int64, pw: Array<Int64>): Array<Array<Int64>> {
    let LOG: Int64 = 18
    let st = Array<Array<Int64>>(LOG, { _ => Array<Int64>(n, { _ => 0 }) })
    for (i in 0..n) {
        st[0][i] = v[i]
    }
    var k: Int64 = 1
    while (k < LOG) {
        let half = pw[k - 1]
        let lim = n - 2 * half + 1
        var i: Int64 = 0
        while (i < lim) {
            st[k][i] = mymin(st[k - 1][i], st[k - 1][i + half])
            i = i + 1
        }
        k = k + 1
    }
    return st
}

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let n = Int64.parse(first[0])
    let q = Int64.parse(first[1])
    let vals = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    // a 为 1 索引
    let a = Array<Int64>(n + 1, { _ => 0 })
    for (i in 0..n) {
        a[i + 1] = vals[i]
    }

    // v0: x = 0 时分数即 a[s]；v1: x 为奇数；v2: x 为偶数且 x >= 2
    let v0 = Array<Int64>(n, { i => a[i + 1] })
    let v1 = Array<Int64>(n, { _ => 0 })
    let v2 = Array<Int64>(n, { _ => 0 })
    for (s in 0..n) {
        let pos = s + 1
        // 奇数 x：分数 = 两个合法邻位中的最大值
        var m1: Int64 = 0
        if (pos > 1) {
            m1 = mymax(m1, a[pos - 1])
        }
        if (pos < n) {
            m1 = mymax(m1, a[pos + 1])
        }
        v1[s] = m1
        // 偶数 x >= 2：min over q 邻位 of max over r 邻位 of a[r]
        if (n == 2) {
            v2[s] = a[pos]
        } else if (pos == 1) {
            v2[s] = mymax(a[1], a[3])
        } else if (pos == 2) {
            v2[s] = a[2]
        } else if (pos == n - 1) {
            v2[s] = a[n - 1]
        } else if (pos == n) {
            v2[s] = mymax(a[n - 2], a[n])
        } else {
            v2[s] = mymax(a[pos], mymin(a[pos - 2], a[pos + 2]))
        }
    }

    // lg[len] = floor(log2(len))
    let lg = Array<Int64>(n + 2, { _ => 0 })
    for (i in 2..(n + 2)) {
        lg[i] = lg[i / 2] + 1
    }
    let pw = Array<Int64>(19, { _ => 0 })
    pw[0] = 1
    for (i in 1..19) {
        pw[i] = pw[i - 1] * 2
    }

    let st0 = buildST(v0, n, pw)
    let st1 = buildST(v1, n, pw)
    let st2 = buildST(v2, n, pw)

    for (_ in 0..q) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let x = Int64.parse(parts[0])
        let l = Int64.parse(parts[1])
        let r = Int64.parse(parts[2])
        let st: Array<Array<Int64>> = if (x == 0) { st0 } else if (x % 2 == 1) { st1 } else { st2 }
        let len = r - l + 1
        let k = lg[len]
        let left = l - 1
        let right = r - pw[k]
        let ans = mymin(st[k][left], st[k][right])
        println(ans)
    }
}
