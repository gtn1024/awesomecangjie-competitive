import std.env.*
import std.convert.*

main() {
    let MOD: Int64 = 998244353
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    // 埃氏筛欧拉函数 phi[1..n]，用 UInt32 节省内存，无需额外素数表
    // 初始化 phi[i]=i，对每个素数 i，把它的所有倍数 j 的 phi[j] *= (1-1/i) = phi[j] - phi[j]/i
    var phi = Array<UInt32>(n + 1, { x: Int64 => UInt32(x) })
    var i: Int64 = 2
    while (i <= n) {
        if (Int64(phi[i]) == i) {
            // i 是素数
            var j = i
            while (j <= n) {
                phi[j] = UInt32(Int64(phi[j]) / i * (i - 1))
                j += i
            }
        }
        i += 1
    }
    // 原地将 phi[k] 转为前缀和 phisum[k] = sum_{y=2}^k phi[y] % MOD（< MOD 可存 UInt32）
    // s[k] = 1 + 2*phisum[k] 为 1..k 中互质对 (i,j) 数量
    var run: Int64 = 0
    var k: Int64 = 1
    while (k <= n) {
        if (k >= 2) {
            run = (run + Int64(phi[k])) % MOD
        }
        phi[k] = UInt32(run)
        k += 1
    }
    // 答案 = sum_{x=1}^n x * s[floor(n/x)]
    // x 与 s 都 < MOD，直接相乘会溢出 Int64，先 (x % MOD) * sval % MOD
    var ans: Int64 = 0
    var x: Int64 = 1
    while (x <= n) {
        let q = n / x
        let sval = (1 + 2 * Int64(phi[q])) % MOD
        ans = (ans + (x % MOD) * sval) % MOD
        x += 1
    }
    println(ans)
}
