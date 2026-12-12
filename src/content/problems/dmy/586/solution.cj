import std.env.*
import std.convert.*
import std.sort.*

func lowerBound(a: Array<Int64>, x: Int64): Int64 {
    var lo: Int64 = 0
    var hi: Int64 = Int64(a.size)
    while (lo < hi) {
        let mid = (lo + hi) / 2
        if (a[Int64(mid)] < x) {
            lo = mid + 1
        } else {
            hi = mid
        }
    }
    return lo
}

main() {
    let reader = getStdIn()
    let nq = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = nq[0]
    let q = nq[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    sort(a)
    let pre = Array<Int64>(n + 1, { _ => 0 })
    for (i in 0..n) {
        pre[i + 1] = pre[i] + a[i]
    }
    for (_ in 0..q) {
        let x = Int64.parse(reader.readln().getOrThrow())
        let k = lowerBound(a, x)
        let ans = x * k - pre[k] + (pre[n] - pre[k]) - x * (n - k)
        println(ans)
    }
}
