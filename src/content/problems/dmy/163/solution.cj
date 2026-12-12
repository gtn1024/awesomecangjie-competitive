import std.convert.*
import std.env.*
import std.sort.*

main(): Int64 {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    // 客户信息
    let T = Array<Int64>(n, { _ => 0 })
    let a = Array<Int64>(n, { _ => 0 })
    let idx = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        T[i] = Int64.parse(parts[0])
        a[i] = Int64.parse(parts[1])
        idx[i] = i
    }
    // 排序下标：按 (T, idx) 升序，处理时即按到达顺序
    let ord = Array<Int64>(n, { i: Int64 => i })
    sort(
        ord,
        lessThan: { l: Int64, r: Int64 =>
            if (T[l] != T[r]) {
                return T[l] < T[r]
            }
            return idx[l] < idx[r]
        }
    )

    let leave = Array<Int64>(n, { _ => 0 })

    var w1: Int64 = 0   // 窗口 1 空闲时刻
    var w2: Int64 = 0   // 窗口 2 空闲时刻
    // 等候队列（存 ord 中的索引，即到达处理顺序序号）
    var qh: Int64 = 0
    let qt = Array<Int64>(n + 1, { _ => 0 })
    var qtlen: Int64 = 0

    // 处理时刻 <= limit 的窗口空出事件：空出的窗口立即接队列队首；
    // 选最早空闲的窗口，同时空出选 1 号
    func drainQueue(limit: Int64): Unit {
        while (qtlen - qh > 0) {
            var useW1: Bool = (w1 <= w2)
            let f: Int64 = if (useW1) { w1 } else { w2 }
            if (f > limit) {
                break
            }
            let ordPos = ord[qt[qh]]
            qh += 1
            let lv = f + a[ordPos]
            if (useW1) {
                w1 = lv
            } else {
                w2 = lv
            }
            leave[idx[ordPos]] = lv
        }
    }

    // 逐个到达的客户
    for (oi in 0..n) {
        let ordPos = ord[oi]
        let tc = T[ordPos]
        // 先处理时刻 <= tc 的窗口空出（接队列）
        drainQueue(tc)
        // 判断是否有空闲窗口；两窗都空选 1 号
        if (w1 <= tc) {
            let lv = tc + a[ordPos]
            w1 = lv
            leave[idx[ordPos]] = lv
        } else if (w2 <= tc) {
            let lv = tc + a[ordPos]
            w2 = lv
            leave[idx[ordPos]] = lv
        } else {
            // 两个窗口都忙，排队
            qt[qtlen] = oi
            qtlen += 1
        }
    }
    // 收尾：剩余队列按窗口空出顺序处理
    drainQueue(9223372036854775807)

    for (i in 0..n) {
        println(leave[i])
    }
    return 0
}
