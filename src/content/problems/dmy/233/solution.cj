import std.env.*
import std.convert.*
import std.collection.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let X = first[1]

    // w == 1 的物品价值非负且不增加体积，全部必选
    var base: Int64 = 0
    var items = ArrayList<(Int64, Int64)>()
    var sumV: Int64 = 0
    for (_ in 0..n) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let w = line[0]
        let v = line[1]
        if (w == 1) {
            base += v
        } else {
            items.add((w, v))
            sumV += v
        }
    }

    // 体积 >= 2 的物品最多选 floor(log2 X) 个，故价值上界 = 2000 * maxCnt
    var maxCnt: Int64 = 0
    var pw: Int64 = 1
    while (pw <= X / 2) {
        maxCnt += 1
        pw *= 2
    }
    var VMAX = maxCnt * 2000
    if (sumV < VMAX) {
        VMAX = sumV
    }

    // dp[v] = 达到价值 v 所需的最小体积乘积，INF 表示不可达
    let INF = X + 1
    let dp = Array<Int64>(VMAX + 1, { _ => INF })
    dp[0] = 1
    var reach: Int64 = 0
    for (it in items) {
        let ww = it[0]
        let vv = it[1]
        var v = reach
        while (v >= 0) {
            let cur = dp[v]
            if (cur <= X) {
                let nd = cur * ww
                if (nd <= X) {
                    let nv = v + vv
                    if (nv <= VMAX && nd < dp[nv]) {
                        dp[nv] = nd
                    }
                }
            }
            v -= 1
        }
        reach += vv
        if (reach > VMAX) {
            reach = VMAX
        }
    }

    var best: Int64 = 0
    var v = 0
    while (v <= reach) {
        if (dp[v] <= X && v > best) {
            best = v
        }
        v += 1
    }

    print("${base + best}")
}
