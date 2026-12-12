import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    // 先压缩成极长连续段（run）序列
    let runs = Array<Int64>(n, { _ => 0 })
    var m: Int64 = 0
    for (i in 0..n) {
        if (i == 0 || a[i] != a[i - 1]) {
            runs[m] = a[i]
            m += 1
        }
    }

    let NIL: Int64 = -1
    let lastRun = Array<Int64>(n + 1, { _ => NIL })
    // middle[v]：v 的相邻两个段之间若恰好只夹一个段，记录夹层值；出现不同夹层或有更宽的间隔则 bad
    let middle = Array<Int64>(n + 1, { _ => NIL })
    let bad = Array<Bool>(n + 1, { _ => false })
    let multi = Array<Bool>(n + 1, { _ => false })

    for (i in 0..m) {
        let v = runs[i]
        if (lastRun[v] == NIL) {
            lastRun[v] = i
        } else {
            multi[v] = true
            let p = lastRun[v]
            if (i == p + 2) {
                let mid = runs[i - 1]
                if (middle[v] == NIL) {
                    middle[v] = mid
                } else if (middle[v] != mid) {
                    bad[v] = true
                }
            } else {
                bad[v] = true
            }
            lastRun[v] = i
        }
    }

    var v1: Int64 = -1
    for (v in 1..=n) {
        if (multi[v]) {
            v1 = v
            break
        }
    }

    if (v1 == -1) {
        // 每场都已经连续，剪掉任何一场都行
        var cnt: Int64 = 0
        for (v in 1..=n) {
            if (lastRun[v] != NIL) {
                cnt += 1
            }
        }
        println(cnt)
        if (cnt > 0) {
            var sb = StringBuilder()
            var first = true
            for (v in 1..=n) {
                if (lastRun[v] != NIL) {
                    if (first) {
                        first = false
                    } else {
                        sb.append(" ")
                    }
                    sb.append(v)
                }
            }
            println(sb.toString())
        }
    } else {
        // 候选只有 v1 与夹层值 u（若存在）
        var ok1 = true
        for (v in 1..=n) {
            if (multi[v] && v != v1) {
                if (bad[v] || middle[v] != v1) {
                    ok1 = false
                    break
                }
            }
        }
        var u: Int64 = -1
        if (!bad[v1] && middle[v1] != NIL) {
            u = middle[v1]
        }
        var ok2 = false
        if (u != -1) {
            ok2 = true
            for (v in 1..=n) {
                if (multi[v] && v != u) {
                    if (bad[v] || middle[v] != u) {
                        ok2 = false
                        break
                    }
                }
            }
        }
        if (ok1 && ok2) {
            if (v1 < u) {
                println(2)
                println("${v1} ${u}")
            } else {
                println(2)
                println("${u} ${v1}")
            }
        } else if (ok1) {
            println(1)
            println(v1)
        } else if (ok2) {
            println(1)
            println(u)
        } else {
            println(0)
        }
    }
}
