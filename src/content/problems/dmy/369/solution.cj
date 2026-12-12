import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let line1 = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = line1[0]
    let q = line1[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    // pre[j] 表示原序列中边 1..j 的异或和（边 i 指 a_i 与 a_{i+1} 的异或），pre[0] = 0
    let pre = Array<Int64>(n, { _ => 0 })
    var i: Int64 = 1
    while (i <= n - 1) {
        pre[i] = pre[i - 1] + (a[i - 1] ^ a[i])
        i += 1
    }
    let total = pre[n - 1]
    for (_ in 0..q) {
        let qline = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let k = qline[0]
        var ans = total
        var idx: Int64 = 1
        while (idx <= k) {
            // 合并连续的被删下标，得到一个删除块 [L, R]
            let L = qline[idx]
            var R = L
            while (idx + 1 <= k && qline[idx + 1] == R + 1) {
                idx += 1
                R = qline[idx]
            }
            // 去掉块内涉及的原边
            var lo = L - 1
            if (lo < 1) { lo = 1 }
            var hi = R
            if (hi > n - 1) { hi = n - 1 }
            ans -= pre[hi] - pre[lo - 1]
            // 块不在两端时，剩余序列中 L-1 与 R+1 变成相邻，补上这条新边
            if (L > 1 && R < n) {
                ans += a[L - 2] ^ a[R]
            }
            idx += 1
        }
        println(ans)
    }
}
