import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    var ans: Int64 = 0
    for (i in 0..(n - 2)) {
        if (a[i] > a[i + 1] && a[i + 1] > a[i + 2]) {
            ans = ans + 1
        }
    }
    println(ans)
}
