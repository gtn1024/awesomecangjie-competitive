import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let q = first[1]

    // pos[v] = 数字 v 当前所在的位置（1-indexed），初始 pos[v] = v
    var pos = Array<Int64>(n + 1, { i: Int64 => i })

    var k = 0
    while (k < q) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let a = line[0]
        let b = line[1]
        let tmp = pos[a]
        pos[a] = pos[b]
        pos[b] = tmp
        k++
    }

    // 反向映射 val[p] = 位置 p 上的数字
    let val = Array<Int64>(n + 1, { _ => 0 })
    for (v in 1..=n) {
        val[pos[v]] = v
    }

    // 从位置 pos[1] 开始顺时针输出
    let start = pos[1]
    for (i in 0..n) {
        let p = ((start - 1 + i) % n) + 1
        print(val[p])
        if (i < n - 1) {
            print(" ")
        }
    }
    println()
}
