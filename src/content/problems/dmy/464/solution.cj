import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let n = Int64.parse(first[0])
    let k = Int64.parse(first[1])
    let s = reader.readln().getOrThrow().toArray()
    let d = k % n
    var ans: Int64 = 0
    var i: Int64 = 0
    while (i < n) {
        if (s[i] == s[(i + d) % n]) {
            ans += 1
        }
        i += 1
    }
    println(ans)
}
