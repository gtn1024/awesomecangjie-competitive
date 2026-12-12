import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let head = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = head[0]
    let m = head[1]
    let k = head[2]
    let at = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let av = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let bt = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let bv = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    // A 前缀：saTime[a]、saHappy[a] 表示吃前 a 道 A 菜的耗时和、快乐和
    let saTime = Array<Int64>(n + 1, { _ => 0 })
    let saHappy = Array<Int64>(n + 1, { _ => 0 })
    var i = 1
    while (i <= n) {
        saTime[i] = saTime[i - 1] + at[i - 1]
        saHappy[i] = saHappy[i - 1] + av[i - 1]
        i++
    }
    // B 前缀
    let sbTime = Array<Int64>(m + 1, { _ => 0 })
    let sbHappy = Array<Int64>(m + 1, { _ => 0 })
    var j = 1
    while (j <= m) {
        sbTime[j] = sbTime[j - 1] + bt[j - 1]
        sbHappy[j] = sbHappy[j - 1] + bv[j - 1]
        j++
    }
    // B 前缀快乐的最大值（存在负快乐菜）
    let maxHappyB = Array<Int64>(m + 1, { _ => 0 })
    maxHappyB[0] = sbHappy[0]
    var jj = 1
    while (jj <= m) {
        if (sbHappy[jj] > maxHappyB[jj - 1]) {
            maxHappyB[jj] = sbHappy[jj]
        } else {
            maxHappyB[jj] = maxHappyB[jj - 1]
        }
        jj++
    }

    var best = Int64.Min
    var a = 0
    while (a <= n) {
        if (saTime[a] > k) {
            break
        }
        let remain = k - saTime[a]
        // 二分找最大的 b，使 sbTime[b] <= remain
        var lo = 0
        var hi = m
        var bmax = 0
        while (lo <= hi) {
            let mid = (lo + hi) / 2
            if (sbTime[mid] <= remain) {
                bmax = mid
                lo = mid + 1
            } else {
                hi = mid - 1
            }
        }
        let cand = saHappy[a] + maxHappyB[bmax]
        if (cand > best) {
            best = cand
        }
        a++
    }

    println(best)
}
