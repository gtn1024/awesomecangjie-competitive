import std.env.*
import std.convert.*

// k 次操作能达到的最大总和：max_v v * (k - v + 2) = (k+2)^2 / 4 向下取整
func maxSum(k: Int64): Int64 {
    let h = k + 2
    return h / 2 * ((h + 1) / 2)
}

func solve(n: Int64): Int64 {
    if (n <= 1) {
        return 0
    }
    var lo: Int64 = 1
    var hi: Int64 = 70000
    while (lo < hi) {
        let mid = (lo + hi) / 2
        if (maxSum(mid) >= n) {
            hi = mid
        } else {
            lo = mid + 1
        }
    }
    return lo
}

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        let n = Int64.parse(reader.readln().getOrThrow())
        println(solve(n))
    }
}
