import std.env.*
import std.convert.*
import std.collection.*
import std.sort.*

// 将序列 a 离散化为名次序列（相同值同名次，从 0 开始），结果写入 out
// 名次定义：a[i] 在去重升序后的序号
func discretize(a: Array<Int64>, out: Array<Int64>): Unit {
    let n = a.size
    // 拷贝并排序去重
    let sorted = Array<Int64>(n, { i: Int64 => a[i] })
    sort(sorted)
    // 建立值 -> 名次 映射
    let map = HashMap<Int64, Int64>()
    var rank: Int64 = 0
    var i = 0
    while (i < n) {
        let v = sorted[i]
        if (!map.contains(v)) {
            map[v] = rank
            rank = rank + 1
        }
        i = i + 1
    }
    // 对每个元素查映射
    for (k in 0..n) {
        out[k] = map[a[k]]
    }
}

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        let n = Int64.parse(reader.readln().getOrThrow())
        let nn = n
        let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let ra = Array<Int64>(nn, { _ => 0 })
        let rb = Array<Int64>(nn, { _ => 0 })
        discretize(a, ra)
        discretize(b, rb)
        var same = true
        for (k in 0..nn) {
            if (ra[k] != rb[k]) {
                same = false
                break
            }
        }
        if (same) {
            println("Yes")
        } else {
            println("No")
        }
    }
}
