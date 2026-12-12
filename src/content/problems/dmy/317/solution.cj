import std.console.*
import std.convert.*
import std.sort.*

main() {
    let reader = Console.stdIn
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let m = first[1]
    let k = first[2]
    let x = first[3]

    // 差分数组，1-indexed，大小 n+2
    let diff = Array<Int64>(n + 2, { _ => 0 })
    var i = Int64(0)
    while (i < m) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let l = line[0]
        let r = line[1]
        let a = line[2]
        diff[l] += a
        diff[r + 1] -= a
        i++
    }

    // 求前缀和得到每秒背景负担 B(t)
    let b = Array<Int64>(n, { _ => 0 })
    var cur = Int64(0)
    var t = Int64(0)
    while (t < n) {
        cur += diff[t + 1]
        b[t] = cur
        t++
    }

    sort(b)

    // 排序后第 (n-k+1) 小的负担，0-indexed 为 b[n-k]
    let threshold = b[n - k]
    let ans = x - threshold
    if (ans < 0) {
        println(-1)
    } else {
        println(ans)
    }
}
