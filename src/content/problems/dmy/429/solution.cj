import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = line[0]
    let k = line[1]
    let s = reader.readln().getOrThrow().toRuneArray()
    // 滑动窗口：窗口 [j-k, j-1] 内 '0' 的个数 cnt
    // 当前位置 j 是 '1' 时，这些 0 都可与 j 配对，ans += cnt
    // 处理完 j 后窗口右移一位：位置 j-k 出窗（j-k>=0 且为 '0' 则 cnt--），位置 j 入窗（为 '0' 则 cnt++）
    var cnt: Int64 = 0
    var ans: Int64 = 0
    var j: Int64 = 0
    while (j < n) {
        if (s[j] == r'1') {
            ans += cnt
        }
        let out = j - k
        if (out >= 0 && s[out] == r'0') {
            cnt -= 1
        }
        if (s[j] == r'0') {
            cnt += 1
        }
        j += 1
    }
    println(ans)
}
