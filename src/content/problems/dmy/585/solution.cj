import std.env.*
import std.convert.*
import std.sort.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let m = first[1]
    let d = first[2]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    sort(b)
    var ans: Int64 = -1
    for (x in a) {
        let lo = x - d
        let hi = x + d
        // 二分找 b 中 <= hi 的最大值
        var l: Int64 = 0
        var r: Int64 = m
        while (l < r) {
            let mid = (l + r) / 2
            if (b[mid] <= hi) {
                l = mid + 1
            } else {
                r = mid
            }
        }
        if (l > 0 && b[l - 1] >= lo) {
            let sum = x + b[l - 1]
            if (sum > ans) {
                ans = sum
            }
        }
    }
    println(ans)
}
