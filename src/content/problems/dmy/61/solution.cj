import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    var cnt = Array<Int64>(1001, { _ => 0 })
    for (x in a) {
        cnt[x] = cnt[x] + 1
    }
    var ans: Int64 = -1
    for (x in 1..1001) {
        if (x % 2 == 0 && cnt[x] % 2 == 1) {
            ans = x
        }
    }
    println(ans)
}
