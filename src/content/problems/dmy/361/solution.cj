import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let X = first[1]
    let P = first[2]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var ans = 0
    var next = 1
    for (i in 0..n) {
        if (i + 1 >= next && a[i] >= P) {
            ans += 1
            next = i + 1 + X + 1
        }
    }
    println(ans)
}
