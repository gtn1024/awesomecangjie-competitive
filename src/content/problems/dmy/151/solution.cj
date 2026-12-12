import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()

    // 假期天数
    let n = Int64.parse(reader.readln().getOrThrow())

    // 每天三种活动的幸福度
    let ha = Array<Int64>(n, { _ => 0 })
    let hb = Array<Int64>(n, { _ => 0 })
    let hc = Array<Int64>(n, { _ => 0 })
    var i: Int64 = 0
    while (i < n) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        ha[i] = Int64.parse(parts[0])
        hb[i] = Int64.parse(parts[1])
        hc[i] = Int64.parse(parts[2])
        i++
    }
    // 合并为 happy[i][x]，x∈{0,1,2} 表示 A/B/C
    let happy = Array<Array<Int64>>(n, { _ => Array<Int64>(3, { _ => 0 }) })
    var k: Int64 = 0
    while (k < n) {
        happy[k][0] = ha[k]
        happy[k][1] = hb[k]
        happy[k][2] = hc[k]
        k++
    }

    // 禁止集 ban[a][b][c] = true 表示连续三天 (a,b,c) 被禁
    let ban = Array<Array<Array<Bool>>>(3, { _ =>
        Array<Array<Bool>>(3, { _ => Array<Bool>(3, { _ => false }) }) })
    let m = Int64.parse(reader.readln().getOrThrow())
    var j: Int64 = 0
    while (j < m) {
        let s = reader.readln().getOrThrow()
        let arr = s.toRuneArray()
        ban[idx(arr[0])][idx(arr[1])][idx(arr[2])] = true
        j++
    }

    // dp[a][b] = 前 i 天中第 i-1 天活动 a、第 i 天活动 b 的最大幸福度
    let NEG = Int64.Min / 4
    var dp = Array<Array<Int64>>(3, { _ => Array<Int64>(3, { _ => NEG }) })
    // 初始化：前两天无三天约束
    var a0: Int64 = 0
    while (a0 < 3) {
        var b0: Int64 = 0
        while (b0 < 3) {
            dp[a0][b0] = happy[0][a0] + happy[1][b0]
            b0++
        }
        a0++
    }

    // 第 3 天起滚动转移
    var day: Int64 = 2
    while (day < n) {
        let ndp = Array<Array<Int64>>(3, { _ => Array<Int64>(3, { _ => NEG }) })
        var prev2: Int64 = 0
        while (prev2 < 3) {
            var prev1: Int64 = 0
            while (prev1 < 3) {
                let cur = dp[prev2][prev1]
                if (cur == NEG) {
                    prev1++
                    continue
                }
                var x: Int64 = 0
                while (x < 3) {
                    if (ban[prev2][prev1][x]) {
                        x++
                        continue
                    }
                    let val = cur + happy[day][x]
                    if (val > ndp[prev1][x]) {
                        ndp[prev1][x] = val
                    }
                    x++
                }
                prev1++
            }
            prev2++
        }
        dp = ndp
        day++
    }

    var ans: Int64 = NEG
    var p: Int64 = 0
    while (p < 3) {
        var q: Int64 = 0
        while (q < 3) {
            if (dp[p][q] > ans) {
                ans = dp[p][q]
            }
            q++
        }
        p++
    }

    if (ans == NEG) {
        println("-1")
    } else {
        println("${ans}")
    }
}

// 字符 Rune -> 活动 0/1/2
func idx(c: Rune): Int64 {
    let u = UInt32(c)
    return Int64(u - UInt32(65))
}
