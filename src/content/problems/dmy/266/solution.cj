import std.console.*
import std.convert.*
import std.env.*
import std.sort.*

main() {
    let reader = getStdIn()
    let line = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let n = Int64.parse(line[0])
    let k = Int64.parse(line[1])
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    sort(a)
    let p = 998244353

    // 预处理 2 的幂
    let pow2 = Array<Int64>(Int64(n) + 1, { _ => 0 })
    pow2[0] = 1
    for (i in 1..=n) {
        pow2[i] = (pow2[i - 1] * 2) % p
    }

    var ans = 0
    var r = Int64(0)  // R_i, 双指针, s[r] <= s[i]+k 的最大下标
    for (i in 0..n) {
        if (r < i) {
            r = i
        }
        while (r + 1 < n && a[r + 1] - a[i] <= k) {
            r = r + 1
        }
        // s[i] 必选, 范围 [i, r] 内其余 r-i 个元素可选可不选
        ans = (ans + pow2[r - i]) % p
    }
    println(ans)
}
