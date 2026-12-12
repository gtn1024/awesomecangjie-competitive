import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let line = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let n = Int64.parse(line[0])
    let k = Int64.parse(line[1])
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    var ans = Int64(0)
    for (l in 0..n) {
        var mx = a[l]
        var mn = a[l]
        for (r in l..n) {
            let v = a[r]
            if (v > mx) {
                mx = v
            }
            if (v < mn) {
                mn = v
            }
            if (mx - mn <= k) {
                ans = ans + 1
            }
        }
    }
    println(ans)
}
