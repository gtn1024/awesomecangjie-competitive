import std.env.*
import std.convert.*

const MAXV = 500000

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    var num = Array<Int64>(MAXV + 1, { _ => 0 })
    for (i in 0..n) {
        num[a[i]] += 1
    }
    var ans = Array<Int64>(MAXV + 1, { _ => 0 })
    for (i in 1..=MAXV) {
        var s: Int64 = 0
        var j = i
        while (j <= MAXV) {
            s += num[j]
            j += i
        }
        ans[i] = s
    }
    let q = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..q) {
        let x = Int64.parse(reader.readln().getOrThrow())
        println(ans[x])
    }
}
