import std.console.*
import std.convert.*

// [R31B] 删除数字
// 数组 A，删除最少的元素使剩余元素之和是 3 的倍数。
// 总和 S%3：0 删 0；1 删 1 个 %3==1 或 2 个 %3==2；2 删 1 个 %3==2 或 2 个 %3==1。

func solve(reader: ConsoleReader): Int64 {
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var c0 = 0
    var c1 = 0
    var c2 = 0
    var s = 0
    for (x in a) {
        let r = x % 3
        s = (s + r) % 3
        if (r == 0) {
            c0 = c0 + 1
        } else if (r == 1) {
            c1 = c1 + 1
        } else {
            c2 = c2 + 1
        }
    }
    if (s == 0) {
        return 0
    } else if (s == 1) {
        // 删 1 个 %3==1，或删 2 个 %3==2，取较小（数量不够则只能选另一方案）
        if (c1 >= 1) {
            return 1
        }
        return 2
    } else {
        // s == 2：删 1 个 %3==2，或删 2 个 %3==1
        if (c2 >= 1) {
            return 1
        }
        return 2
    }
}

main() {
    let reader = Console.stdIn
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        println(solve(reader))
    }
}
