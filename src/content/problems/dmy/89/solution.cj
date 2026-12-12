import std.env.*
import std.convert.*
import std.collection.*
import std.sort.*

main(): Int64 {
    let reader = getStdIn()
    let line1 = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = line1[0]
    let m = line1[1]

    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let k = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    // 按类型分组机器人坐标
    let pa1 = ArrayList<Int64>()
    let pa2 = ArrayList<Int64>()
    let pa3 = ArrayList<Int64>()
    var ii = 0
    while (ii < n) {
        if (k[ii] == 1) {
            pa1.add(a[ii])
        } else if (k[ii] == 2) {
            pa2.add(a[ii])
        } else {
            pa3.add(a[ii])
        }
        ii++
    }
    sort(pa1)
    sort(pa2)
    sort(pa3)
    sort(b)

    let n1 = pa1.size
    let n2 = pa2.size
    let n3 = pa3.size

    // 复制成数组方便索引
    let A1 = pa1.toArray()
    let A2 = pa2.toArray()
    let A3 = pa3.toArray()

    // 剩余垃圾数组 (复用), remb 存放未被1/2类清理的垃圾坐标
    // check(x): 返回是否可行
    func check(x: Int64): Bool {
        // 1类机器人区间 [A1[j]-x, A1[j]] 合并
        // 由于 A1 已排序, 区间右端点 A1[j] 递增, 左端点 A1[j]-x 也递增
        // 合并: 若当前区间左端点 <= 上一个右端点则合并
        var g1l = ArrayList<Int64>()
        var g1r = ArrayList<Int64>()
        var j = 0
        while (j < n1) {
            let l = A1[j] - x
            let r = A1[j]
            if (g1r.size > 0 && l <= g1r[g1r.size - 1]) {
                g1r[g1r.size - 1] = r
            } else {
                g1l.add(l)
                g1r.add(r)
            }
            j++
        }

        // 2类机器人区间 [A2[j], A2[j]+x] 合并
        var g2l = ArrayList<Int64>()
        var g2r = ArrayList<Int64>()
        j = 0
        while (j < n2) {
            let l = A2[j]
            let r = A2[j] + x
            if (g2r.size > 0 && l <= g2r[g2r.size - 1]) {
                g2r[g2r.size - 1] = r
            } else {
                g2l.add(l)
                g2r.add(r)
            }
            j++
        }

        // 扫描垃圾, 判断是否被1类或2类覆盖; 收集未覆盖垃圾到 remb
        let remb = ArrayList<Int64>()
        var p1 = 0
        var p2 = 0
        var bi = 0
        while (bi < m) {
            let bp = b[bi]
            // 推进 p1: 跳过右端点 < bp 的区间
            while (p1 < g1r.size && g1r[p1] < bp) {
                p1++
            }
            var cov1 = false
            if (p1 < g1r.size && g1l[p1] <= bp) {
                cov1 = true
            }
            var cov = cov1
            if (!cov) {
                while (p2 < g2r.size && g2r[p2] < bp) {
                    p2++
                }
                if (p2 < g2r.size && g2l[p2] <= bp) {
                    cov = true
                }
            }
            if (!cov) {
                remb.add(bp)
            }
            bi++
        }

        // 用3类机器人贪心清理 remb (已排序) 配合 A3 (已排序)
        var ri = 0
        var rj = 0
        let rm = remb.size
        while (ri < rm) {
            // 找一个能到 remb[ri] 的机器人
            var found = false
            while (rj < n3) {
                let aj = A3[rj]
                let dist = if (aj >= remb[ri]) { aj - remb[ri] } else { remb[ri] - aj }
                if (dist > x) {
                    if (aj > remb[ri]) {
                        // aj 太靠右, 后续更靠右, 无法到达 -> 永远无法
                        return false
                    }
                    // aj 太靠左, 跳过
                    rj++
                } else {
                    found = true
                    break
                }
            }
            if (!found) {
                return false
            }
            let aj = A3[rj]
            let bi2 = remb[ri]
            // 计算这个机器人最远能向右覆盖到的坐标 FR
            var fr: Int64
            if (aj <= bi2) {
                fr = aj + x
            } else {
                let rem = x - (aj - bi2)
                // opt1: 先向左到 bi2 再向右
                var opt1 = bi2 + rem
                if (aj > opt1) {
                    opt1 = aj
                }
                // opt2: 先向右再向左回到 bi2
                let opt2 = aj + rem / 2
                fr = if (opt1 >= opt2) { opt1 } else { opt2 }
            }
            // 用这个机器人清理 remb[ri..] 中 <= fr 的垃圾
            while (ri < rm && remb[ri] <= fr) {
                ri++
            }
            rj++
        }
        return true
    }

    // 二分答案
    var lo = Int64(-1)
    var hi = Int64(2000000000000000005)  // ~2e18, 必可行 (有3类机器人)
    while (lo + 1 < hi) {
        let mid = (lo + hi) / 2
        if (check(mid)) {
            hi = mid
        } else {
            lo = mid
        }
    }
    println(hi)
    return 0
}
