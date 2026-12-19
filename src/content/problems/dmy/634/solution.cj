import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var prev: Int64 = 0
    var ans: Int64 = 0
    for (i in 0..n) {
        let idx = i + 1
        let t = max(b[i], prev + 1)
        let cur = (t + idx - 1) / idx * idx
        ans += cur - b[i]
        prev = cur
    }
    println(ans)
}
