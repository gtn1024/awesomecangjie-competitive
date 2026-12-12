import std.env.*
import std.convert.*
import std.sort.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let m = first[1]
    var keys = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        keys[i] = line[0] * (m + 1) + line[1]
    }
    sort(keys)

    // sufMax[i]：排序后第 i 个及之后路灯中 y 的最大值，即右侧（xi > X）的最大 y
    var sufMax = Array<Int64>(n, { _ => 0 })
    var cur: Int64 = 0
    var t = n - 1
    while (t >= 0) {
        if (keys[t] % (m + 1) > cur) {
            cur = keys[t] % (m + 1)
        }
        sufMax[t] = cur
        t -= 1
    }

    // minL：左侧（xi <= X）路灯的最小 y，没有时视为 m+1
    // maxR：右侧（xi > X）路灯的最大 y，没有时视为 0
    var minL: Int64 = m + 1
    var ans: Int64 = 0
    var prevX: Int64 = 0
    var i: Int64 = 0
    while (i < n) {
        let curX = keys[i] / (m + 1)
        let maxR = sufMax[i]
        // X 在 [prevX, curX-1] 时 minL / maxR 不变
        let cnt = minL - maxR
        if (cnt > 0) {
            ans += cnt * (curX - prevX)
        }
        var j = i
        while (j < n && keys[j] / (m + 1) == curX) {
            if (keys[j] % (m + 1) < minL) {
                minL = keys[j] % (m + 1)
            }
            j += 1
        }
        i = j
        prevX = curX
    }
    // 最后一段 X 在 [prevX, m]，右侧无点，maxR 视为 0
    let cnt = minL
    if (cnt > 0) {
        ans += cnt * (m - prevX + 1)
    }
    println(ans)
}
