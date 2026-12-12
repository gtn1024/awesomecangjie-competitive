import std.env.*
import std.convert.*
import std.collection.*
import std.sort.*

main() {
    let reader = getStdIn()
    let line0 = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = line0[0]
    let q = line0[1]
    let L = line0[2]

    var listA = ArrayList<Int64>()
    var listB = ArrayList<Int64>()
    for (_ in 0..n) {
        let xy = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        if (xy[1] == 0) {
            listA.add(xy[0])
        } else {
            listB.add(xy[0])
        }
    }
    let na = listA.size
    let nb = listB.size
    sort(listA)
    sort(listB)

    for (_ in 0..q) {
        let tk = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let t = tk[0]
        let k = tk[1]
        let period = 2 * L
        let tp = t % period
        let d = if (tp <= L) { tp } else { period - tp }
        var lo = k - nb
        if (lo < 0) {
            lo = 0
        }
        var hi = k
        if (hi > na) {
            hi = na
        }
        // 二分最大的 x，满足条件 1：A 中取出的最大值 <= B 中未取的最小值
        while (lo < hi) {
            let mid = (lo + hi + 1) / 2
            let good = mid == 0 || k - mid >= nb || listA[mid - 1] + d <= listB[k - mid] + L - d
            if (good) {
                lo = mid
            } else {
                hi = mid - 1
            }
        }
        // 条件 2（B 中取出的最大值 <= A 中未取的最小值）在数学上必然满足；答案取两边取出的最大值
        var ans = if (lo > 0) { listA[lo - 1] + d } else { listB[k - 1] + L - d }
        if (k - lo > 0) {
            let cand = listB[k - lo - 1] + L - d
            if (cand > ans) {
                ans = cand
            }
        }
        println(ans)
    }
}
