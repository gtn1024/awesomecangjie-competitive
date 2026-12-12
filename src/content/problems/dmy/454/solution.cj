import std.convert.*
import std.env.*
import std.sort.*

// 逆推：每次把唯一最大值 p 改为 p - 次大值，
// 合法当且仅当 p - 次大值 <= 其余元素的最小值。
// 排序后数组上，这一步等价于：弹出最大、把 p - 次大 插回队首，
// 其余元素相对顺序不变，环形缓冲 O(1) 每步。
func solve(reader: ConsoleReader): Unit {
    let n = Int64.parse(reader.readln().getOrThrow())
    let nn = n
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({
        p: String => Int64.parse(p)
    })
    var cur = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({
        p: String => Int64.parse(p)
    })
    // 与目标 a 逐位不同的位置个数，为 0 即相等
    var diff: Int64 = 0
    var i: Int64 = 0
    while (i < nn) {
        if (a[i] != cur[i]) {
            diff += 1
        }
        i += 1
    }
    // 按值排序并保留编号：val * BASE + idx
    let BASE: Int64 = 2097152
    let keys = Array<Int64>(nn, { _ => 0 })
    i = 0
    while (i < nn) {
        keys[i] = cur[i] * BASE + i
        i += 1
    }
    sort(keys)
    // 环形缓冲：队首在 head，队尾在 tail-1；前插 head--，后弹 tail--
    let SLACK = 26 * nn + 64
    let vals = Array<Int64>(nn + SLACK, { _ => 0 })
    let ids = Array<Int64>(nn + SLACK, { _ => 0 })
    var head = SLACK
    var tail = SLACK + nn
    i = 0
    while (i < nn) {
        let k = keys[i]
        vals[SLACK + i] = k / BASE
        ids[SLACK + i] = k % BASE
        i += 1
    }
    var cnt: Int64 = 0
    while (true) {
        if (diff == 0) {
            println(cnt)
            return
        }
        // 弹出当前最大值
        tail -= 1
        let p = vals[tail]
        let pidx = ids[tail]
        // 最大值不唯一则无法继续逆推
        if (vals[tail - 1] == p) {
            println("-1")
            return
        }
        let sec = vals[tail - 1]
        let d = p - sec
        // p - 次大 必须不超过其余元素的最小值（队首）
        if (d > vals[head]) {
            println("-1")
            return
        }
        if (a[pidx] == p && a[pidx] != d) {
            diff += 1
        } else if (a[pidx] != p && a[pidx] == d) {
            diff -= 1
        }
        head -= 1
        vals[head] = d
        ids[head] = pidx
        cnt += 1
    }
}

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    var k: Int64 = 0
    while (k < t) {
        solve(reader)
        k += 1
    }
}
