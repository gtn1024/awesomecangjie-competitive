import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let k = first[0]
    let x = first[1]
    var ans: Int64 = 0
    var i: Int64 = 0
    while (i < k) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let n = line[0]
        let m = line[1]
        if (n <= x || m == 1) {
            ans += 1
        }
        i += 1
    }
    println(ans)
}
