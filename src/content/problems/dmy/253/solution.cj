import std.env.*
import std.convert.*
import std.collection.*
import std.sort.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let nn = n
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    sort(b)
    // 核心值落在 [-4,4]：任意两元素和落在 [-8,8]，必相互兼容，全部保留。
    // 至多保留一个 ≤ -5 的值（两个其和 ≤ -10 必越界），至多保留一个 ≥ 5 的值。
    // 分类与去重后枚举：仅核心；核心 + 一个负极端；核心 + 一个正极端；核心 + 一负一正（需 |L+R| ≤ 9）。
    var core = Array<Int64>(9, { _ => 0 }) // core[i] 对应值 i - 4
    var negExtreme = ArrayList<Int64>([]) // 所有 ≤ -5 的值
    var posExtreme = ArrayList<Int64>([]) // 所有 ≥ 5 的值
    for (x in b) {
        if (x >= -4 && x <= 4) {
            core[Int64(x + 4)] += 1
        } else if (x <= -5) {
            negExtreme.add(x)
        } else {
            posExtreme.add(x)
        }
    }
    // 核心前缀和 P[i] = core[0]+...+core[i]
    let P = Array<Int64>(9, { _ => 0 })
    var s: Int64 = 0
    for (i in 0..9) {
        s += core[i]
        P[i] = s
    }
    // sumcnt(a,b)：核心值落在 [a,b]（裁剪到 [-4,4]）的元素个数
    let sumcnt = { a0: Int64, b0: Int64 =>
        var aa = a0
        var bb = b0
        if (aa < -4) { aa = -4 }
        if (aa > 4) { aa = 4 }
        if (bb < -4) { bb = -4 }
        if (bb > 4) { bb = 4 }
        var r: Int64 = 0
        if (aa <= bb) {
            let ia = aa + 4
            let ib = bb + 4
            r = P[Int64(ib)] - (if (ia - 1 >= 0) { P[Int64(ia - 1)] } else { 0 })
        }
        r
    }
    var best: Int64 = 1
    let onlyCore = sumcnt(-4, 4)
    if (onlyCore > best) { best = onlyCore }
    sort(negExtreme)
    sort(posExtreme)
    let negCnt = negExtreme.size
    let posCnt = posExtreme.size
    // 负极端去重（升序），枚举「核心 + 一个 L」
    var prevL: Int64 = -1000000000000
    for (k in 0..negCnt) {
        let L = negExtreme[k]
        if (L == prevL) { continue }
        prevL = L
        let size = 1 + sumcnt(-9 - L, 4)
        if (size > best) { best = size }
    }
    // 正极端去重（升序），枚举「核心 + 一个 R」
    var prevR: Int64 = -1000000000000
    for (k in 0..posCnt) {
        let R = posExtreme[k]
        if (R == prevR) { continue }
        prevR = R
        let size = 1 + sumcnt(-4, 9 - R)
        if (size > best) { best = size }
    }
    // 「核心 + 一负一正」：枚举去重 L（升序），对每个 L 在升序 posExtreme 中二分找
    // 落在 [max(5, -9-L), 9-L] 的最小 R。L 越大（接近 -5）保留核心越多，故从大到小枚举
    // 并维护 best；当 L 过小、即便取到最大可能核心也无法超越 best 时停止。
    var prevL2: Int64 = -1000000000000
    var k2 = negCnt - 1
    while (k2 >= 0) {
        let L = negExtreme[k2]
        k2 -= 1
        if (L == prevL2) { continue }
        prevL2 = L
        // R 的合法窗口 [rlo, rhi]，且 R ≥ 5
        var rlo = -9 - L
        if (rlo < 5) { rlo = 5 }
        let rhi = 9 - L
        if (rlo > rhi) { continue }
        if (rhi < 5) { continue }
        // 二分：在升序 posExtreme 中找第一个 ≥ rlo 的下标
        var lo = 0
        var hi = posCnt
        while (lo < hi) {
            let mid = (lo + hi) >> 1
            if (posExtreme[mid] < rlo) {
                lo = mid + 1
            } else {
                hi = mid
            }
        }
        if (lo < posCnt && posExtreme[lo] <= rhi) {
            let R = posExtreme[lo]
            let size = 2 + sumcnt(-9 - L, 9 - R)
            if (size > best) { best = size }
        }
    }
    println(nn - best)
}
