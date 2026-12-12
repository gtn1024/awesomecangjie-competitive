import std.env.*
import std.convert.*
import std.sort.*
import std.collection.*

// 判断 d 是否为合法频道周期：所有余数恰好出现两次
func valid(a: Array<Int64>, d: Int64, buf: Array<Int64>): Bool {
    let n = a.size
    // 先做一次廉价预筛：0 号设备的同余伙伴必须恰好只有一个
    var cnt = 0
    for (i in 1..n) {
        if ((a[i] - a[0]) % d == 0) {
            cnt += 1
        }
    }
    if (cnt != 1) {
        return false
    }

    for (i in 0..n) {
        buf[i] = a[i] % d
    }
    sort(buf)
    var i = 0
    while (i < n) {
        var j = i + 1
        while (j < n && buf[j] == buf[i]) {
            j += 1
        }
        if (j - i != 2) {
            return false
        }
        i = j
    }
    return true
}

main(): Int64 {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    // 合法周期必定整除某个 |a_i - a_0|（0 号设备的同余伙伴）
    let cand = ArrayList<Int64>()
    for (i in 1..n) {
        var x = a[i] - a[0]
        if (x < 0) {
            x = -x
        }
        var p: Int64 = 1
        while (p * p <= x) {
            if (x % p == 0) {
                cand.add(p)
                if (p * p != x) {
                    cand.add(x / p)
                }
            }
            p += 1
        }
    }
    sort(cand)

    // 去重
    let uniq = ArrayList<Int64>()
    var last: Int64 = -1
    for (v in cand) {
        if (v != last) {
            uniq.add(v)
            last = v
        }
    }

    let buf = Array<Int64>(n, { _ => 0 })
    var idx = uniq.size - 1
    while (idx >= 0) {
        let d = uniq[idx]
        // 共有 n/2 个互不相同的余数，均落在 [0, d-1] 内，故 d >= n/2
        if (d < n / 2) {
            break
        }
        if (valid(a, d, buf)) {
            println(d)
            return 0
        }
        idx -= 1
    }
    println(-1)
    return 0
}
