import std.convert.*
import std.env.*

func solve() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let nn = n
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let cnt = Array<Int64>(32, { _ => 0 })
    var x: Int64 = 0
    for (v in a) {
        x ^= v
        for (b in 0..32) {
            if (((x >> b) & 1) == 1) {
                cnt[b] += 1
            }
        }
    }
    let total = nn + 1
    var ans: Int64 = 0
    for (b in 0..32) {
        let ones = cnt[b]
        ans += ones * (total - ones) * (Int64(1) << b)
    }
    println(ans)
}

main() {
    solve()
}
