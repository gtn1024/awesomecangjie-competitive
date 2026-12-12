import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let line1 = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let n = Int64.parse(line1[0])
    let m = Int64.parse(line1[1])
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })

    // 可以不操作，答案至少是原数组最大值
    var ans = a[0]
    for (i in 0..Int64(a.size)) {
        if (a[i] > ans) {
            ans = a[i]
        }
    }

    var pref = Array<Int64>(a.size + 1, { _ => 0 })
    for (i in 0..Int64(a.size)) {
        pref[i + 1] = pref[i] + a[i]
    }

    // 枚举区间 [l, r]（0-based），把和集中到右端点 r 需要 r - l 次操作
    var l = Int64(0)
    while (l < n) {
        var r = l
        while (r < n) {
            if (r - l <= m) {
                let s = pref[r + 1] - pref[l]
                if (s > ans) {
                    ans = s
                }
            }
            r++
        }
        l++
    }

    // n >= 2 且 m >= 1 时可以产生一个 0
    if (n >= 2 && m >= 1) {
        if (0 > ans) {
            ans = 0
        }
    }

    println(ans)
}
