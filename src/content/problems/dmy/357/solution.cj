import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true)[0]
    let n = Int64.parse(reader.readln().getOrThrow().split(" ", removeEmpty: true)[0])
    let s = reader.readln().getOrThrow().split(" ", removeEmpty: true)[0]

    // 字母在环上的位置
    let pos = Array<Int64>(26, { _ => 0 })
    var i: Int64 = 0
    for (ch in a) {
        pos[Int64(ch) - 97] = i
        i += 1
    }

    // 环上任意两位置之间的最短距离
    let dist = Array<Array<Int64>>(26, { _ => Array<Int64>(26, { _ => 0 }) })
    for (x in 0..26) {
        for (y in 0..26) {
            let d = if (x > y) { x - y } else { y - x }
            dist[x][y] = if (d > 13) { 26 - d } else { d }
        }
    }

    let INF = 1000000000000
    // rel[x] 为相对值，实际值 = rel[x] + offset：
    // 一根手指在上一按位置 prev，另一根手指在 x
    var rel = Array<Int64>(26, { _ => INF })
    var offset: Int64 = 0
    var prev = pos[Int64(a[0]) - 97]
    rel[prev] = 0

    for (ch in s) {
        let cpos = pos[Int64(ch) - 97]
        // 用 prev 处手指按当前字符：所有状态整体平移
        let d1 = dist[prev][cpos]
        offset += d1
        // 用闲置手指 x 按当前字符：转移为 rel[prev] = min(rel[prev], best - d1)
        var best = INF
        for (x in 0..26) {
            let v = rel[x] + dist[x][cpos]
            if (v < best) { best = v }
        }
        if (best - d1 < rel[prev]) { rel[prev] = best - d1 }
        prev = cpos
    }

    var ans = INF
    for (x in 0..26) {
        if (rel[x] < ans) { ans = rel[x] }
    }
    println(ans + offset)
}
