import std.env.*
import std.convert.*
import std.collection.*

main() {
    let reader = getStdIn()
    let nm = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let n = nm[0]
    let m = nm[1]
    let nn = n
    let mm = m
    // 价值（下标 0 为虚根）
    var a = Array<Int64>(nn + 1, { _ => 0 })
    let av = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    for (i in 1..=nn) {
        a[i] = av[i - 1]
    }
    // 前置 p_i，建子节点表
    var children = Array<ArrayList<Int64>>(nn + 1, { _ => ArrayList<Int64>() })
    let pv = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    for (i in 1..=nn) {
        children[pv[i - 1]].add(i)
    }
    // dp[i][j]：以 i 为根的子树（已合并部分）选 j 个知识点的最大价值
    let w = mm + 2
    var dp = Array<Array<Int64>>(nn + 1, { _ => Array<Int64>(w, { _ => -1 }) })
    for (i in 0..=nn) {
        dp[i][1] = a[i]
    }
    var siz = Array<Int64>(nn + 1, { _ => 1 })
    var x = nn
    while (x >= 0) {
        let kids = children[x]
        var i: Int64 = 0
        while (i < kids.size) {
            let y = kids[i]
            // 合并子树 y 到 x（01 背包，从大到小）
            let sy = siz[y]
            var s = siz[x]
            if (s >= w) {
                s = w - 1
            }
            while (s >= 1) {
                if (dp[x][s] >= 0) {
                    let bmax = if (sy < w) { sy } else { w - 1 }
                    for (b in 1..=bmax) {
                        if (dp[y][b] < 0) {
                            continue
                        }
                        let ns = s + b
                        if (ns >= w) {
                            break
                        }
                        let nd = dp[x][s] + dp[y][b]
                        if (nd > dp[x][ns]) {
                            dp[x][ns] = nd
                        }
                    }
                }
                s -= 1
            }
            siz[x] += sy
            i += 1
        }
        x -= 1
    }
    println(dp[0][mm + 1])
}
