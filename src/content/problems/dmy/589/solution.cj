import std.env.*

var gdata = Array<Byte>(0, { _ => 0 })
var gpos: Int64 = 0

func nextInt(): Int64 {
    while (gpos < gdata.size && Int64(gdata[gpos]) <= 32) { gpos += 1 }
    var x: Int64 = 0
    while (gpos < gdata.size && Int64(gdata[gpos]) > 32) {
        x = x * 10 + Int64(gdata[gpos]) - 48
        gpos += 1
    }
    return x
}

var a = Array<Int64>(0, { _ => 0 })
var pre = Array<Int64>(0, { _ => 0 })
var n: Int64 = 0

// 睡过的总时长，范围 [0, x]
func slept(x: Int64): Int64 {
    if (x <= 0) {
        return 0
    }
    // 找到最后一个 <= x 的 A_i 下标（1-based），i in 1..=n
    var lo: Int64 = 1
    var hi: Int64 = n
    while (lo < hi) {
        let mid = (lo + hi + 1) / 2
        if (a[mid] <= x) {
            lo = mid
        } else {
            hi = mid - 1
        }
    }
    let i = lo
    // 完整睡眠段数：段 j 从 A_{2j} 到 A_{2j+1}，j in 1..=(n-1)/2
    // 已完整结束的段：A_{2j+1} <= x，即 2j+1 <= i
    let full = (i - 1) / 2
    var ans = pre[Int64(full)]
    if (i % 2 == 0) {
        // 正处于第 (i/2) 段睡眠中（A_i 是入睡点）
        ans += x - a[i]
    }
    return ans
}

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    n = nextInt()
    let nn = n
    a = Array<Int64>(nn + 1, { _ => 0 })
    pre = Array<Int64>(nn + 1, { _ => 0 })
    for (i in 1..=nn) {
        a[i] = nextInt()
    }
    for (i in 1..=(nn - 1) / 2) {
        pre[i] = pre[i - 1] + a[2 * i + 1] - a[2 * i]
    }
    let q = nextInt()
    for (_ in 0..q) {
        let l = nextInt()
        let r = nextInt()
        println(slept(r) - slept(l))
    }
}
