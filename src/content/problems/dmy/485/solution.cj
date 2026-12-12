import std.env.*
import std.convert.*
import std.collection.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let nn = n
    let frR = Array<ArrayList<Int64>>(nn, { _ => ArrayList<Int64>() })
    let frC = Array<ArrayList<Int64>>(nn, { _ => ArrayList<Int64>() })
    var i: Int64 = 0
    while (i < n) {
        let candR = ArrayList<Int64>()
        let candC = ArrayList<Int64>()
        var mn = a[i]
        var mx = a[i]
        var j = i
        while (j >= 0) {
            if (a[j] < mn) {
                mn = a[j]
            }
            if (a[j] > mx) {
                mx = a[j]
            }
            let r = mx - mn
            var bestc: Int64 = -1
            if (j == 0) {
                bestc = 0
            } else {
                let rs = frR[j - 1]
                let cs = frC[j - 1]
                var lo: Int64 = 0
                var hi = rs.size - 1
                var idx: Int64 = -1
                while (lo <= hi) {
                    let mid = (lo + hi) / 2
                    if (rs[mid] < r) {
                        idx = mid
                        lo = mid + 1
                    } else {
                        hi = mid - 1
                    }
                }
                if (idx >= 0) {
                    bestc = cs[idx]
                }
            }
            if (bestc >= 0) {
                candR.add(r)
                candC.add(bestc + 1)
            }
            j -= 1
        }
        let R2 = ArrayList<Int64>()
        let C2 = ArrayList<Int64>()
        var maxc: Int64 = 0
        var k: Int64 = 0
        while (k < candR.size) {
            let c = candC[k]
            if (c > maxc) {
                R2.add(candR[k])
                C2.add(c)
                maxc = c
            }
            k += 1
        }
        frR[i] = R2
        frC[i] = C2
        i += 1
    }
    let last = frC[n - 1]
    println(last[last.size - 1])
}
