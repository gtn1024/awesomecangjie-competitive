import std.env.*
import std.convert.*

let MOD: Int64 = 998244353

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow()
    let nn = n
    // pre[i] = s[0..i) 中 X 的个数
    let pre = Array<Int64>(nn + 1, { _ => 0 })
    var i: Int64 = 0
    for (ch in s) {
        pre[i + 1] = pre[i] + (if (ch == b'X') { 1 } else { 0 })
        i += 1
    }
    // inv[d] = d 在模 MOD 下的逆元，d 最大为 n+1
    let inv = Array<Int64>(nn + 2, { _ => 0 })
    inv[1] = 1
    var d: Int64 = 2
    while (d <= nn + 1) {
        inv[d] = MOD - MOD / d * inv[MOD % d] % MOD
        d += 1
    }
    var prev = Array<Int64>(nn, { _ => 1 })
    var cur = Array<Int64>(nn, { _ => 0 })
    var len: Int64 = 2
    while (len <= nn) {
        var l: Int64 = 0
        while (l + len <= nn) {
            let r = l + len - 1
            // 内部 X 数 = pre[r] - pre[l+1]，分母 = 2 + 内部 X 数
            let den = 2 + pre[r] - pre[l + 1]
            cur[l] = (prev[l + 1] + prev[l]) % MOD * inv[den] % MOD
            l += 1
        }
        let tmp = prev
        prev = cur
        cur = tmp
        len += 1
    }
    println(prev[0])
}
