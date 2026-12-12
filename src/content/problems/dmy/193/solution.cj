import std.console.*
import std.convert.*

main() {
    let reader = Console.stdIn
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        let n = Int64.parse(reader.readln().getOrThrow())
        let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        // 统计每个值出现次数的最大值。Ai in [1, n]，用数组计数。
        let cnt = Array<Int64>(Int64(n + 1), { _ => 0 })
        var mx = 0
        for (x in a) {
            cnt[x] = cnt[x] + 1
            if (cnt[x] > mx) {
                mx = cnt[x]
            }
        }
        var d = 2 * mx - n - 1
        if (d < 0) {
            d = 0
        }
        println(d)
    }
}
