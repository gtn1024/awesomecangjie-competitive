import std.env.*
import std.convert.*
import std.sort.*

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        let nm = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let n = nm[0]
        let m = nm[1]
        let s = reader.readln().getOrThrow().toArray()
        let ind = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let c = reader.readln().getOrThrow().toArray()
        sort(c)
        let cnt = Array<Int64>(n + 1, { _ => 0 })
        for (i in 0..m) {
            cnt[ind[i]] += 1
        }
        var j: Int64 = 0
        var k: Int64 = m - 1
        for (p in 1..=n) {
            if (cnt[p] > 0) {
                s[p - 1] = c[j]
                j += 1
                k -= cnt[p] - 1
            }
        }
        println(String.fromUtf8(s))
    }
}
