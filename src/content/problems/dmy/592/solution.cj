import std.convert.*
import std.env.*

func solve(reader: ConsoleReader): Unit {
    let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = parts[0]
    let h = parts[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    // 判断毒效持续 k 秒时，总伤害（中毒秒数）是否达到 h
    func enough(k: Int64): Bool {
        var dmg: Int64 = 0
        for (i in 0..(n - 1)) {
            let gap = a[i + 1] - a[i]
            dmg += if (gap < k) { gap } else { k }
            if (dmg >= h) {
                return true
            }
        }
        dmg += k
        return dmg >= h
    }

    var lo: Int64 = 1
    var hi: Int64 = h
    while (lo < hi) {
        let mid = lo + (hi - lo) / 2
        if (enough(mid)) {
            hi = mid
        } else {
            lo = mid + 1
        }
    }
    println(lo)
}

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        solve(reader)
    }
}
