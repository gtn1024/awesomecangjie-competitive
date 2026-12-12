import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let line1 = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let n = Int64.parse(line1[0])
    let m = Int64.parse(line1[1])

    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let c = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    let nn = n
    let mm = m

    // dp[i][j] = max value using a[0..i), b[0..j) merged into d[0..i+j)
    // 所有元素 a,b,c >= 1，所以 i,j 都 >= 1 时一定可达（至少全用 a 或全用 b 路径）。
    // 初始化 0 即可，因为每一步都加上正贡献，dp 单调；用 -1 哨兵标记不可达也可，但这里转移会从边界填满。
    let NEG: Int64 = -1000000000000000
    var dp = Array<Array<Int64>>(nn + 1, { _ =>
        Array<Int64>(mm + 1, { _ => NEG })
    })

    dp[0][0] = 0
    var i = 1
    while (i <= nn) {
        dp[i][0] = dp[i - 1][0] + a[i - 1] * c[i - 1]
        i = i + 1
    }
    var j = 1
    while (j <= mm) {
        dp[0][j] = dp[0][j - 1] + b[j - 1] * c[j - 1]
        j = j + 1
    }
    i = 1
    while (i <= nn) {
        j = 1
        while (j <= mm) {
            let pos = i + j - 1
            let v1 = dp[i - 1][j] + a[i - 1] * c[pos]
            let v2 = dp[i][j - 1] + b[j - 1] * c[pos]
            var best = v1
            if (v2 > best) {
                best = v2
            }
            dp[i][j] = best
            j = j + 1
        }
        i = i + 1
    }

    println(dp[nn][mm])
}
