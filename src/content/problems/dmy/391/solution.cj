import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let l = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    var sum: Int64 = 0
    var mx: Int64 = 0
    for (x in l) {
        sum = sum + x
        if (x > mx) {
            mx = x
        }
    }
    println(if (mx * 2 < sum) { "Yes" } else { "No" })
}
