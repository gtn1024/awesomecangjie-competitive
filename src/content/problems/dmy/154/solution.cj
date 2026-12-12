import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let line1 = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let n = Int64.parse(line1[0])
    let r = Int64.parse(line1[1])
    let c = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    var cur = r
    var ans = r
    for (i in 0..n) {
        cur += c[i]
        if (cur > ans) {
            ans = cur
        }
    }
    println(ans)
}
