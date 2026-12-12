import std.convert.*
import std.env.*
import std.collection.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let n = first[0]
    let k = first[1]
    let s = reader.readln().getOrThrow()

    // 滚动 DP，状态用扁平数组 buf[digit*(k) + len] 表示：当前前缀末尾为 digit、最后一段长度为 len 的合法密码数。
    // len 取 1..k-1（长度达到 k 即非法）。digit 取 1..k。
    // 用两块缓冲区交替，避免每轮重新分配。
    // 转移（第 i 位填 x）：
    //   - 旧 dp[x][len] 整体右移一位变成新 dp[x][len+1]（len+1 <= k-1），超出丢弃；
    //   - 新 dp[x][1] = g - f[x]，其中 g = sum_x f[x]，f[x] = sum_{len=1..k-1} dp[x][len]；
    //   - 其它列 y != x 清零。
    let MOD = 998244353
    let kk = Int64(k)
    let stride = kk // len 0..k-1，下标 0..k-1；只用 1..k-1
    // 两块缓冲
    let a = Array<Int64>((kk + 1) * stride, { _ => 0 })
    let b = Array<Int64>((kk + 1) * stride, { _ => 0 })

    // 第一位单独初始化
    let bytes = s.toArray() // 数字是 ASCII，按字节处理即可
    let ch0 = bytes[0]
    if (ch0 == 0x30) {
        // '0' 未知，所有 digit 置 1
        var xx = 1
        while (xx <= kk) {
            a[xx * stride + 1] = 1
            xx = xx + 1
        }
    } else {
        let xx = Int64(UInt32(ch0) - 0x30)
        a[xx * stride + 1] = 1
    }

    var cur = a
    var nxt = b
    var i = 1
    while (i < n) {
        // 先算 f[x] 和 g
        var g: Int64 = 0
        // f 复用一个固定小数组（k+1 个元素），不重新分配
        // 用局部变量足够：k<=9，直接展开或用小数组
        // 这里复用 nxt 里暂不使用的 [0..stride] 区间无意义，单独建小数组开销可忽略；
        // 但为避免分配，用一块预分配的 fbuf。
        // fbuf 放在循环外更省；这里每轮重置即可。
        var fi = 0
        // 借用 nxt 的第 0 行存 f（digit 0 不用）
        while (fi <= kk) {
            nxt[fi * stride + 0] = 0
            fi = fi + 1
        }
        var x = 1
        while (x <= kk) {
            var sum: Int64 = 0
            var base = x * stride
            var len = 1
            while (len < kk) {
                sum = sum + cur[base + len]
                len = len + 1
            }
            sum = sum % MOD
            nxt[x * stride + 0] = sum // f[x] 暂存
            g = (g + sum) % MOD
            x = x + 1
        }
        // 处理第 i 位
        let ch = bytes[i]
        var fixX: Int64 = -1
        if (ch != 0x30) {
            fixX = Int64(UInt32(ch) - 0x30)
        }
        var xx = 1
        while (xx <= kk) {
            if (fixX < 0 || xx == fixX) {
                // 该列右移 + 新首项
                let curBase = xx * stride
                let nxtBase = xx * stride
                // 先清零该列（因为之前 f 存在 len=0，len>=1 仍是旧值需覆盖）
                var cl = 1
                while (cl < kk) {
                    nxt[nxtBase + cl] = 0
                    cl = cl + 1
                }
                // 从 len=k-1 倒序写到 len=2
                var l = kk - 1
                while (l >= 2) {
                    nxt[nxtBase + l] = cur[curBase + l - 1]
                    l = l - 1
                }
                nxt[nxtBase + 1] = (g - nxt[nxtBase + 0] + MOD) % MOD
            } else {
                // 清零该列
                let nxtBase = xx * stride
                nxt[nxtBase + 0] = 0
                var cl = 1
                while (cl < kk) {
                    nxt[nxtBase + cl] = 0
                    cl = cl + 1
                }
            }
            xx = xx + 1
        }
        // 清掉 len=0 暂存位（f），避免污染下一次
        var z = 0
        while (z <= kk) {
            nxt[z * stride + 0] = 0
            z = z + 1
        }
        // 交换 cur / nxt
        let t = cur
        cur = nxt
        nxt = t
        i = i + 1
    }

    var ans: Int64 = 0
    var x = 1
    while (x <= kk) {
        let base = x * stride
        var len = 1
        while (len < kk) {
            ans = (ans + cur[base + len]) % MOD
            len = len + 1
        }
        x = x + 1
    }
    println(ans)
}
