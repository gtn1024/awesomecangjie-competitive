import std.env.*
import std.convert.*

main() {
    let p = getStdIn().readln().getOrThrow().split(" ", removeEmpty: true).map({ s: String => Int64.parse(s) })
    let cnt = Array<Int64>(3, { _ => 0 })
    for (x in p) {
        cnt[x - 1] += 1
    }
    var ans: Int64 = 0
    for (i in 0..3) {
        if (cnt[i] % 2 == 1) {
            ans += 1
        }
    }
    println(ans)
}
