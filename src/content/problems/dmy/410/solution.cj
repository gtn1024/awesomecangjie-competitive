import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    var cur: Int64 = 0
    for (i in 0..n) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let x = Int64.parse(line[1])
        if (line[0] == "A") {
            cur = (cur + x) % 998244353
        } else {
            cur = (cur * x) % 998244353
        }
        println(cur)
    }
}
