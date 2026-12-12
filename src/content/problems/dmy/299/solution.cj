import std.env.*
import std.convert.*
import std.collection.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let nn = n
    // 目标排列：柱 j（1-indexed）最终落出小球 a[j]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    // 当前每根柱子上的小球：pos[j] 表示柱 (j+1) 上的小球编号
    var pos = Array<Int64>(nn, { i: Int64 => i + 1 })
    // 记录每次相邻交换的柱子编号 p（连接柱 p 与 p+1），按执行顺序（从高到低）
    var ops = ArrayList<Int64>()
    // 从左到右依次把目标球 a_j 移到柱 j
    for (j in 0..nn) {
        let target = a[j]
        // 找到 target 当前所在柱 q（必有 q >= j，因为 0..j-1 已就位）
        var q = j
        while (pos[q] != target) {
            q = q + 1
        }
        // 把 target 从柱 q 一路向左交换到柱 j
        // 交换 pos[k-1],pos[k] 对应柱 k 与 k+1 之间，p = k
        var k = q
        while (k > j) {
            let tmp = pos[k - 1]
            pos[k - 1] = pos[k]
            pos[k] = tmp
            ops.add(k)
            k = k - 1
        }
    }
    // 输出：第一行 k，接下来 k 行 "h p"
    // 执行顺序即 ops 的顺序；第一个最先执行（最高轨道），高度递减
    let k = Int64(ops.size)
    println(k)
    var h: Int64 = 1000000000 - 1
    for (i in 0..k) {
        println("${h} ${ops[i]}")
        h = h - 1
    }
}
