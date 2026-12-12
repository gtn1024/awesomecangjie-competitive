import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let nn = n
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    // 差分数组按值 1..n 建立，大小 n+2，下标 0..n+1
    let diff = Array<Int64>(nn + 2, { _ => 0 })

    var i = 0
    while (i < (nn + 1) / 2) {
        let u = a[i]
        let v = a[nn - 1 - i]
        var l = u
        var r = v
        if (l > r) {
            l = v
            r = u
        }
        if (l < r) {
            diff[l] += 1
            diff[r] -= 1
        }
        i += 1
    }

    // 前缀和：覆盖次数为 0 的阈值 x 即为答案，先数出个数 k
    var k: Int64 = 0
    var cur: Int64 = 0
    i = 1
    while (i <= nn) {
        cur += diff[i]
        if (cur == 0) {
            k += 1
        }
        i += 1
    }
    println(k)

    // 第二遍扫描直接输出合法阈值，空格分隔，行尾换行
    var sep = ""
    cur = 0
    i = 1
    while (i <= nn) {
        cur += diff[i]
        if (cur == 0) {
            print(sep)
            print(i)
            sep = " "
        }
        i += 1
    }
    println()
}
