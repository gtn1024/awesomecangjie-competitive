import std.convert.*
import std.env.*

func solve(reader: ConsoleReader) {
    let header = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = header[0]
    let m = header[1]
    let nn = n

    // fix[i]：第 i 位（从左数 1-based）的固定数字，-1 表示无限制
    let fix = Array<Int64>(nn, { _ => -1 })
    var k = 0
    while (k < m) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let a = line[0] - 1 // 转 0-based 下标
        fix[a] = line[1]
        k = k + 1
    }

    // nxt[i]：i 及之后第一个 fix 位置，没有则为 -1
    let nxt = Array<Int64>(nn, { _ => -1 })
    var last: Int64 = -1
    var j = nn - 1
    while (j >= 0) {
        if (fix[j] != -1) {
            last = j
        }
        nxt[j] = last
        j = j - 1
    }

    var ok = true
    let ans = Array<Int64>(nn, { _ => 0 })
    var i = 0
    while (i < nn && ok) {
        var prev: Int64
        if (i == 0) {
            prev = -1 // 第一位没有前驱，下界为 0；后续会用 1 约束最高位
        } else {
            prev = ans[i - 1]
        }

        // 未来约束带来的下界 L：必须能让某 fix 位置取到目标值。
        // 平滑约束下，从 i 到 fixPos 距离 dis，d[i] 至少为 fixVal - dis。
        var L: Int64
        if (nxt[i] == -1) {
            L = 0
        } else {
            let fixPos = nxt[i]
            let dis = fixPos - i
            L = fix[fixPos] - dis
            if (L < 0) {
                L = 0
            }
        }

        if (fix[i] != -1) {
            var d = fix[i]
            if (i == 0) {
                if (nn > 1 && d == 0) {
                    ok = false
                }
            } else {
                let diff = d - prev
                if (diff < 0) {
                    // d < prev
                    if (prev - d > 1) {
                        ok = false
                    }
                } else if (diff > 1) {
                    ok = false
                }
            }
            // 是否可能为未来留余地？fix 固定，无法调整
            if (d < L) {
                ok = false // 给未来定的下界都达不到
            }
            ans[i] = d
        } else {
            // 选最小可行：需 >= L，且（i>=1 时）需 >= prev-1 且 <= prev+1，首位需 >= 1
            var lo = L
            if (i == 0) {
                if (nn > 1) {
                    if (lo < 1) {
                        lo = 1
                    }
                } else {
                    if (lo < 0) {
                        lo = 0
                    }
                }
            } else {
                if (lo < prev - 1) {
                    lo = prev - 1
                }
                if (lo < 0) {
                    lo = 0
                }
                if (lo > prev + 1) {
                    // 无法同时满足「跟前一位差<=1」和「给未来留余地」
                    ok = false
                }
            }
            if (ok) {
                if (lo > 9) {
                    ok = false
                } else {
                    ans[i] = lo
                }
            }
        }
        i = i + 1
    }

    if (!ok) {
        println("-1")
        return
    }

    var idx = 0
    while (idx < nn) {
        print(ans[idx])
        idx = idx + 1
    }
    println()
}

main() {
    let reader = getStdIn()
    solve(reader)
}
