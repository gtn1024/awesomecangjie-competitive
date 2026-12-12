import std.convert.*
import std.env.*
import std.sort.*

func solve(reader: ConsoleReader): Unit {
    let nx = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = nx[0]
    let x = nx[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    sort(a)
    // pre[i] = a[0..i) 的前缀和
    let pre = Array<Int64>(n + 1, { _ => 0 })
    for (i in 0..n) {
        pre[i + 1] = pre[i] + a[i]
    }
    // 水位 h 所需水量：cnt 根柱子低于 h，cost = h*cnt - pre[cnt]
    func cost(h: Int64): Int64 {
        // 找 a[i] < h 的个数（lower_bound）
        var lo = 0
        var hi = n
        while (lo < hi) {
            let mid = (lo + hi) / 2
            if (a[mid] < h) {
                lo = mid + 1
            } else {
                hi = mid
            }
        }
        return h * lo - pre[lo]
    }
    var hi = a[n - 1] + x
    var ans = 1
    var lo = 1
    while (lo <= hi) {
        let mid = (lo + hi) / 2
        if (cost(mid) <= x) {
            ans = mid
            lo = mid + 1
        } else {
            hi = mid - 1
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
