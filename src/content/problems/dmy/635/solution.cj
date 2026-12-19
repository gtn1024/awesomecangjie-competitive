import std.env.*
import std.convert.*
import std.sort.*

func abs64(x: Int64): Int64 {
    if (x < 0) { -x } else { x }
}

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    sort(a)
    var ans = Int64.Max
    for (i in 0..n) {
        var l: Int64 = 0
        var r: Int64 = n - 1
        if (l == i) { l += 1 }
        if (r == i) { r -= 1 }
        let target = a[l] + a[r]
        let maxDist = a[r] - a[l]
        var lo = l
        var hi = r + 1
        while (lo < hi) {
            let mid = (lo + hi) / 2
            if (2 * a[mid] >= target) {
                hi = mid
            } else {
                lo = mid + 1
            }
        }
        var minDist = maxDist
        let left = if (lo - 1 == i) { lo - 2 } else { lo - 1 }
        let right = if (lo == i) { lo + 1 } else { lo }
        if (left >= l) {
            let d = abs64(2 * a[left] - target)
            if (d < minDist) { minDist = d }
        }
        if (right <= r) {
            let d = abs64(2 * a[right] - target)
            if (d < minDist) { minDist = d }
        }
        let width = (maxDist - minDist) / 2
        if (width < ans) { ans = width }
    }
    println(ans)
}
