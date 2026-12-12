import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    var ans: Int64 = -1
    for (i in 0..n) {
        if (a[i] % 2 != 0 && a[i] > ans) {
            ans = a[i]
        }
    }
    println(ans)
}
