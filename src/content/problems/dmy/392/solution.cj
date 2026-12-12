import std.env.*
import std.convert.*
import std.sort.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    sort(s, descending: true)
    var ans: Int64 = 0
    for (i in 0..(n / 3)) {
        ans = ans + s[i]
    }
    println(ans)
}
