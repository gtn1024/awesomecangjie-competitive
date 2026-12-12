import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let v = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = v[0]
    let l = v[1]
    let r = v[2]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var cur: Int64 = 0
    var ans: Int64 = 0
    for (i in 0..n) {
        if (a[i] >= l && a[i] <= r) {
            cur = cur + 1
            if (cur > ans) {
                ans = cur
            }
        } else {
            cur = 0
        }
    }
    println(ans)
}
