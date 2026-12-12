import std.convert.*
import std.env.*
import std.sort.*

func solve(reader: ConsoleReader) {
    let n = Int64.parse(reader.readln().getOrThrow())
    var a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    sort(a)
    var ans: Int64 = 0
    var cur: Int64 = a[0]
    for (i in 1..n) {
        var target = cur + 1
        if (a[i] > target) {
            target = a[i]
        }
        ans += target - a[i]
        cur = target
    }
    println(ans)
}

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        solve(reader)
    }
}
