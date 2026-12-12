import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow().split(" ", removeEmpty: true)[0])
    let full = (Int64(1) << n) - 1
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    // a[mask - 1] 即为子集 mask 的合作效果
    let kn = n + 1
    let NEG = Int64(-1) << 62
    // dp[st][k][f]：已分配集合 st、分成 k 组，f=1 表示已出现单人小组
    let dp = Array<Int64>((full + 1) * kn * 2, { _ => NEG })
    dp[0] = 0
    var st: Int64 = 0
    while (st <= full) {
        let remaining = full ^ st
        if (remaining != 0) {
            // 钦定下一组必须包含未分配的最小元素，保证每种划分只被枚举一次
            let x = remaining & (-remaining)
            let rest = remaining ^ x
            var k: Int64 = 0
            while (k <= n) {
                let base = ((st * kn) + k) * 2
                let v0 = dp[base]
                let v1 = dp[base + 1]
                if (v0 != NEG || v1 != NEG) {
                    var sub = rest
                    while (true) {
                        let t = x | sub
                        let nst = st | t
                        let nb = ((nst * kn) + (k + 1)) * 2
                        let av = a[t - 1]
                        if (v0 != NEG) {
                            let nv = v0 + av
                            // sub == 0 时新组是单人小组，状态升级为 f=1
                            let idx = if (sub == 0) { nb + 1 } else { nb }
                            if (nv > dp[idx]) { dp[idx] = nv }
                        }
                        if (v1 != NEG) {
                            let nv = v1 + av
                            if (nv > dp[nb + 1]) { dp[nb + 1] = nv }
                        }
                        if (sub == 0) { break }
                        sub = (sub - 1) & rest
                    }
                }
                k += 1
            }
        }
        st += 1
    }
    var k: Int64 = 2
    while (k <= n) {
        println(dp[((full * kn) + k) * 2 + 1])
        k += 1
    }
}
