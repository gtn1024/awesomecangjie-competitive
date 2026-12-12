import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = parts[0]
    let x = parts[1]
    // 字典序最小的度数序列：
    // 前 n-x+1 个节点度数为 1（直径链两个端点 + 所有 n-x-1 个额外叶子）；
    // 中间链上 x-1 个节点中，前 x-2 个度数为 2，最后一个（节点 n）吸收全部额外叶子，
    // 度数为 2 + (n-x-1) = n-x+1。
    let ones = n - x + 1   // 度数为 1 的节点个数
    var i = Int64(0)
    while (i < ones) {
        if (i > Int64(0)) {
            print(" ")
        }
        print("1")
        i++
    }
    // 中间度数为 2 的节点：共 (x-1)-1 = x-2 个
    var j = Int64(0)
    let twos = x - 2
    while (j < twos) {
        print(" 2")
        j++
    }
    // 最后一个节点（节点 n）吸收全部额外叶子
    let last = n - x + 1
    print(" ")
    println(last)
}
