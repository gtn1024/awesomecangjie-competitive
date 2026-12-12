import std.convert.*
import std.env.*
import std.collection.*

main() {
    let reader = getStdIn()
    let line0 = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = line0[0]
    let m = line0[1]

    // 读入 m 条指令
    let xs = Array<Int64>(m, { _ => 0 })
    for (i in 0..m) {
        xs[i] = Int64.parse(reader.readln().getOrThrow())
    }

    // 倒序处理：每条指令第一次遇到（即该同学最后一次被移动）的，按倒序加入 moved，
    // 这样 moved 末尾是最早被移动的，开头是最后被移动的。
    let seen = HashSet<Int64>()
    let moved = ArrayList<Int64>()
    var i = m - 1
    while (i >= 0) {
        let x = xs[i]
        if (!seen.contains(x)) {
            seen.add(x)
            moved.add(x)
        }
        i = i - 1
    }

    // 输出：moved 按加入顺序（最后被移动的在最前），再输出未被移动的同学（编号 1..n 保持原序）
    var first = true
    for (idx in 0..moved.size) {
        if (!first) {
            print(" ")
        }
        print(moved[idx])
        first = false
    }
    for (v in 1..(n + 1)) {
        if (!seen.contains(Int64(v))) {
            if (!first) {
                print(" ")
            }
            print(Int64(v))
            first = false
        }
    }
    println()
}
