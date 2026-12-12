import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    var ans: Int64 = 0
    var mx: Int64 = 0
    for (i in 0..n) {
        if (a[i] > mx) {
            ans += 1
            mx = a[i]
        }
    }
    println(ans)
}
