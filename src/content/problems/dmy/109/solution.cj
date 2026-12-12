import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var cnt = 0
    var i = Int64(0)
    while (i < n) {
        // 第 (i+1) 张卡片上的数字是 a[i]；条件 a_{a_{i+1}} == i+1
        if (a[a[i] - 1] == i + 1) {
            cnt++
        }
        i++
    }
    println(cnt)
}
