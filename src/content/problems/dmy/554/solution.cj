import std.env.*
import std.convert.*

func winOf(c: Rune): Int64 {
    if (c == r'R') {
        return 1
    }
    if (c == r'P') {
        return 2
    }
    return 0
}

func tieOf(c: Rune): Int64 {
    if (c == r'R') {
        return 0
    }
    if (c == r'P') {
        return 1
    }
    return 2
}

main() {
    let n = Int64.parse(getStdIn().readln().getOrThrow())
    let s = getStdIn().readln().getOrThrow()
    let runes = s.toRuneArray()
    let total = if (Int64(runes.size) < n) {
        Int64(runes.size)
    } else {
        n
    }
    let NEG: Int64 = -1000000000
    var prev = Array<Int64>(3, { _ => NEG })
    var started = false
    for (i in 0..total) {
        let c = runes[i]
        if (c != r'R' && c != r'P' && c != r'S') {
            continue
        }
        let tie = tieOf(c)
        let win = winOf(c)
        var cur = Array<Int64>(3, { _ => NEG })
        for (g in [tie, win]) {
            var best: Int64 = 0
            if (started) {
                best = NEG
                for (h in 0..3) {
                    if (h != g && prev[h] > best) {
                        best = prev[h]
                    }
                }
            }
            if (best != NEG) {
                cur[g] = best + (if (g == win) { 1 } else { 0 })
            }
        }
        prev = cur
        started = true
    }
    var ans: Int64 = 0
    for (g in 0..3) {
        if (prev[g] > ans) {
            ans = prev[g]
        }
    }
    println(ans)
}
