import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = line[0]
    let m = line[1]
    let INF = Int64.Min / 4
    let stateCount = (m + 1) * 6
    var cur = Array<Int64>(stateCount, { _ => INF })
    var nxt = Array<Int64>(stateCount, { _ => INF })
    // dp[j][t][g]：已安排若干天、恰好玩 j 天游戏，t=最近一次刷题专题（0 套路 / 1 思维 / 2 未刷过），g=前一天是否玩游戏
    cur[0 * 6 + 2 * 2 + 0] = 0
    for (i in 0..n) {
        let l = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let a = l[0]
        let b = l[1]
        for (k in 0..stateCount) {
            nxt[k] = INF
        }
        for (j in 0..m + 1) {
            let jj = j * 6
            for (t in 0..3) {
                let base = jj + t * 2
                for (g in 0..2) {
                    let v = cur[base + g]
                    if (v == INF) {
                        continue
                    }
                    // 玩游戏：前一天没有玩游戏才能玩
                    if (g == 0 && j < m) {
                        let to = (j + 1) * 6 + t * 2 + 1
                        if (v > nxt[to]) {
                            nxt[to] = v
                        }
                    }
                    // 刷套路题：最近一次刷题不是套路题
                    if (t != 0) {
                        let to = jj + 0 * 2 + 0
                        let nv = v + a
                        if (nv > nxt[to]) {
                            nxt[to] = nv
                        }
                    }
                    // 刷思维题：最近一次刷题不是思维题
                    if (t != 1) {
                        let to = jj + 1 * 2 + 0
                        let nv = v + b
                        if (nv > nxt[to]) {
                            nxt[to] = nv
                        }
                    }
                }
            }
        }
        let tmp = cur
        cur = nxt
        nxt = tmp
    }
    var ans = INF
    let base = m * 6
    for (t in 0..3) {
        for (g in 0..2) {
            if (cur[base + t * 2 + g] > ans) {
                ans = cur[base + t * 2 + g]
            }
        }
    }
    println(ans)
}
