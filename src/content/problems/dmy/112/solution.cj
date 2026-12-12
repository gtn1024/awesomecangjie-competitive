import std.console.*
import std.convert.*

main() {
    let reader = Console.stdIn
    let header = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = header[0]
    let a = header[1]
    let b = header[2]
    let c = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    // f = 当前位置所在段为「同值」（操作 1）时的最小花费
    // g = 当前位置所在段为「递增」（操作 2）时的最小花费
    var f = a
    var g = b
    for (i in 1..n) {
        let prev = c[i - 1]
        let cur = c[i]
        let nf = if (cur == prev) { f } else { (if (f < g) { f } else { g }) + a }
        let ng = if (cur == prev + 1) { g } else { (if (f < g) { f } else { g }) + b }
        f = nf
        g = ng
    }
    let ans = if (f < g) { f } else { g }
    println(ans)
}
