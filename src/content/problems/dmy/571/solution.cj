import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let k = first[1]
    let x = first[2]
    let h = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var total: Int64 = 0
    for (i in 0..n) {
        total += h[i]
    }
    var cnt: Int64 = 0
    var best: Int64 = 0
    var left: Int64 = 0
    for (r in 0..n) {
        if (h[r] >= x) {
            cnt += 1
        }
        while (r - left + 1 > k) {
            if (h[left] >= x) {
                cnt -= 1
            }
            left += 1
        }
        if (cnt > best) {
            best = cnt
        }
    }
    println(total - best * x)
}
