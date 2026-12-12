import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let mask = Array<UInt64>(n, { _ => 0 })
    for (i in 0..n) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        for (j in 1..parts.size) {
            mask[i] = mask[i] | (1 << (parts[j] - 1))
        }
    }
    var ans: Int64 = 0
    for (i in 0..n) {
        var cnt: Int64 = 0
        for (j in 0..n) {
            if ((mask[j] & mask[i]) == mask[j]) {
                cnt += 1
            }
        }
        if (cnt > ans) {
            ans = cnt
        }
    }
    println(ans)
}
