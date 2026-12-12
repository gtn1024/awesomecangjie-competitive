import std.env.*
import std.convert.*
import std.sort.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let nn = n
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    // 编码 (a_i, i) 为 a_i * n + i，排序后按值分组
    var enc = Array<Int64>(nn, { _ => 0 })
    for (i in 0..nn) {
        enc[i] = a[i] * nn + i
    }
    sort(enc)

    let MOD: Int64 = 998244353
    var ans: Int64 = 0
    var i: Int64 = 0
    while (i < nn) {
        let v = enc[i] / nn
        var j = i
        while (j < nn && enc[j] / nn == v) {
            j += 1
        }
        let m = j - i
        // 前缀奇偶性为 1 的前缀个数：
        // 每对相邻位置 (p_k, p_{k+1}) 贡献 p_{k+1} - p_k，m 为奇数时最后一段 [p_m, n] 贡献 n - p_m
        var cnt1: Int64 = 0
        var k: Int64 = 0
        while (k + 1 < m) {
            cnt1 += (enc[i + k + 1] % nn) - (enc[i + k] % nn)
            k += 2
        }
        if (m % 2 == 1) {
            cnt1 += nn - (enc[i + m - 1] % nn)
        }
        let cnt0 = nn + 1 - cnt1
        let c = (cnt0 % MOD) * (cnt1 % MOD) % MOD
        ans = (ans + (v % MOD) * c) % MOD
        i = j
    }
    println(ans)
}
