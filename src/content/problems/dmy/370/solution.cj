import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow()
    let arr = s.toRuneArray()
    let MOD: Int64 = 998244353
    // zsum: 已扫描的 0 的位置（1 起下标）之和
    // jsum: 所有 (0 的位置 i, 1 的位置 j)，i < j 的 i 之和
    // ab: 所有满足 i < j < k 且 S[i]=0、S[j]=S[k]=1 的三元组的 i 之和
    var zsum: Int64 = 0
    var jsum: Int64 = 0
    var ab: Int64 = 0
    var ans: Int64 = 0
    for (p in 0..n) {
        if (arr[p] == r'0') {
            ans = (ans + ab * (n - p)) % MOD
            zsum += p + 1
        } else {
            ab = (ab + jsum) % MOD
            jsum = (jsum + zsum) % MOD
        }
    }
    println(ans)
}
