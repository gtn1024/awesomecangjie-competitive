import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let m = first[1]

    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let p = if (n > 1) {
        reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ q: String => Int64.parse(q) })
    } else {
        Array<Int64>(0, { _ => 0 })
    }

    // w[i]: 根到职位 i+1 的路径上职位编号之和（0 基下标）
    let w = Array<Int64>(n, { _ => 0 })
    w[0] = 1
    var base: Int64 = a[0]
    for (i in 1..n) {
        w[i] = w[p[i - 1] - 1] + (i + 1)
        base = base + a[i] * w[i]
    }

    // 保序匹配 DP：dp[i][j] = 用前 i 个职位、前 j 个候选人能获得的最大增益
    // 滚动两行：prev 为 dp[i-1]，cur 为 dp[i]
    var prev = Array<Int64>(m + 1, { _ => 0 })
    var cur = Array<Int64>(m + 1, { _ => 0 })
    for (i in 0..n) {
        let wi = w[i]
        let ai = a[i]
        cur[0] = 0
        for (j in 1..(m + 1)) {
            let gain = prev[j - 1] + (b[j - 1] - ai) * wi
            let t = if (prev[j] > cur[j - 1]) { prev[j] } else { cur[j - 1] }
            cur[j] = if (t > gain) { t } else { gain }
        }
        let tmp = prev
        prev = cur
        cur = tmp
    }

    println(base + prev[m])
}
