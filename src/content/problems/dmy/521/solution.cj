import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let m = first[1]
    let diff = Array<Int64>(m + 2, { _ => 0 })
    for (_ in 0..n) {
        let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let p = a[0]
        let d = a[1]
        let t = a[2]
        if (t >= 1) {
            diff[1] += p
            diff[t + 1] -= p
        }
        if (t < m) {
            diff[t + 1] += d
            diff[m + 1] -= d
        }
    }
    let sb = StringBuilder()
    var cur: Int64 = 0
    for (j in 1..=m) {
        cur += diff[j]
        if (j > 1) {
            sb.append(" ")
        }
        sb.append(cur)
    }
    println(sb.toString())
}
